public with sharing class PartToProductGuard {
    public static void validateCurrentUserCanRun() {
        // Verify profile is System Administrator and permission set 'CQ Product Admin' assigned
        User u = [SELECT Id, Profile.Name FROM User WHERE Id = :UserInfo.getUserId() LIMIT 1];
        if (u.Profile == null || u.Profile.Name != 'System Administrator') {
            throw new SecurityException('Job must be executed by a System Administrator profile user.');
        }

        /// Query permission set
        PermissionSet ps = [SELECT Id, Name FROM PermissionSet WHERE Name = 'CQ_Product_Admin' LIMIT 1];
        if (ps == null) {
            throw new SecurityException('PermissionSet CQ_Product_Admin not found in org.');
        }

        Integer cnt = [
            SELECT count()
            FROM PermissionSetAssignment
            WHERE AssigneeId = :UserInfo.getUserId()
              AND PermissionSetId = :ps.Id
        ];
        if (cnt == 0) {
            throw new SecurityException('User must be assigned the CQ Product Admin permission set.');
        }
    }
}