public with sharing class PartToProductBatch implements Database.Batchable<sObject>, Database.Stateful {

   public Database.QueryLocator start(Database.BatchableContext BC) {
         // Select active parts which do not have Product__c set
        String q = 'SELECT Id, Name, Part_Number__c, /, Product__c ' +
                   'FROM SQX_Part__c ' +
                   'WHERE Active__c = true AND Product__c = null';
        return Database.getQueryLocator(q);
   }

   public void execute(Database.BatchableContext BC, List<SObject> scope) {
       List<SQX_Part__c> parts = (List<SQX_Part__c>) scope;
       PartProductSyncService.syncPartsWithProducts(parts);
   }

   public void finish(Database.BatchableContext BC) {
       // Optional: Send a notification or perform any final actions
   }
}