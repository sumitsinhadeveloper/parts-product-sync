@IsTest
private class PartToProductBatchTest {
    private static Id getProfileIdByName(String profileName) {
        return [SELECT Id FROM Profile WHERE Name = :profileName LIMIT 1].Id;
    }

    private static PermissionSet getPermissionSetByName(String apiName) {
        return [SELECT Id FROM PermissionSet WHERE Name = :apiName LIMIT 1];
    }

    @IsTest
    static void testAdminWithPermissionSet_createsAndLinksProducts() {
        // Create admin user
        Profile adminProfile = [SELECT Id FROM Profile WHERE Name = 'System Administrator' LIMIT 1];
        User admin = new User(
            Alias = 'admtest',
            Email = 'admintestsync@gmail.com',
            EmailEncodingKey = 'UTF-8',
            LastName = 'AdminTest',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US',
            TimeZoneSidKey = 'America/Los_Angeles',
            UserName = 'admin.synctest' + System.currentTimeMillis() + '@example.com',
            ProfileId = adminProfile.Id
        );
        insert admin;

        // Ensure permission set exists in org (should be deployed as metadata). Query it.
        PermissionSet ps = [SELECT Id, Name FROM PermissionSet WHERE Name = 'CQ_Product_Admin' LIMIT 1];//

        // Create some parts to process
        List<SQX_Part__c> parts = new List<SQX_Part__c>();
        parts.add(new SQX_Part__c(Name='Part A', Part_Number__c='P-A-001', Active__c=true));
        parts.add(new SQX_Part__c(Name='Part B', Part_Number__c='P-B-002', Active__c=true));
        insert parts;

        // Pre-create a Product2 that matches Part A to test linking existing product
        Product2 existing = new Product2(Name='Part A', ProductCode='P-A-001', IsActive=true);
        insert existing;

        // Run as admin and assign permission set
        System.runAs(admin) {
            // assign permission set
            PermissionSetAssignment psa = new PermissionSetAssignment(AssigneeId = admin.Id, PermissionSetId = ps.Id);
            insert psa;

            // Execute batch directly (skip scheduler guard since guard checks PS and profile)
            Test.startTest();
            String jobId = PartToProductScheduler.scheduleJob(
            'Test_PartToProductScheduler',
            '0 0 6 * * ?' // Example cron expression: Jan 1, 2025 at midnight
        );
            Database.executeBatch(new PartToProductBatch(), 200);
            Test.stopTest();
        }

        // Assert results: Part A should reference existing product; Part B will get a newly created product
        SQX_Part__c pA = [SELECT Id, Product__c FROM SQX_Part__c WHERE Name='Part A' LIMIT 1];
        System.assertEquals(existing.Id, pA.Product__c, 'Part A should reference existing product');

        SQX_Part__c pB = [SELECT Id, Product__c FROM SQX_Part__c WHERE Name='Part B' LIMIT 1];
        System.assertNotEquals(null, pB.Product__c, 'Part B should have a new product created and linked');

        Product2 newP = [SELECT Id, Name, ProductCode FROM Product2 WHERE Id = :pB.Product__c];
        System.assertEquals('Part B', newP.Name);
        System.assertEquals('P-B-002', newP.ProductCode);
    }

    @IsTest
    static void testNonAdminOrMissingPermissionSet_denied() {
        // Create a standard user
        Profile stdProfile = [SELECT Id FROM Profile WHERE Name = 'Standard User' LIMIT 1];
        User stdUser = new User(
            Alias = 'stdtest',
            Email = 'standard.test' + System.currentTimeMillis() + '@example.com',
            EmailEncodingKey = 'UTF-8',
            LastName = 'StdTest',
            LanguageLocaleKey = 'en_US',
            LocaleSidKey = 'en_US',
            TimeZoneSidKey = 'America/Los_Angeles',
            UserName = 'standard.synctest' + System.currentTimeMillis() + '@example.com',
            ProfileId = stdProfile.Id
        );
        insert stdUser;

        System.runAs(stdUser) {
            Test.startTest();
            try {
                // Scheduler.execute would call guard and should throw
                (new PartToProductScheduler()).execute(null);
                System.assert(false, 'Expected SecurityException not thrown for non-admin');
            } catch (Exception ex) {
                System.assert(ex.getMessage().contains('System Administrator') || ex.getMessage().contains('PermissionSet'), 'Expected a security-related exception');
            }
            Test.stopTest();
        }
    }
}