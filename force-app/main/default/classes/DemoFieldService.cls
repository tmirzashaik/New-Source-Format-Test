public with sharing class DemoFieldService {

    /**
     * Updates Demo_Field__c on the given Demo_Object__c records.
     * Bulk safe: one SOQL query and one DML statement regardless of record count.
     */
    public static void updateDemoField(Set<Id> recordIds, String newValue) {
        if (recordIds == null || recordIds.isEmpty()) {
            return;
        }

        List<Demo_Object__c> records = [
            SELECT Id, Demo_Field__c
            FROM Demo_Object__c
            WHERE Id IN :recordIds
            WITH USER_MODE
        ];

        for (Demo_Object__c rec : records) {
            rec.Demo_Field__c = newValue;
        }

        if (!records.isEmpty()) {
            update as user records;
        }
    }

    /**
     * Returns the current value of Demo_Field__c for a single record,
     * or null when the record is not found.
     */
    public static String getDemoFieldValue(Id recordId) {
        if (recordId == null) {
            return null;
        }

        List<Demo_Object__c> records = [
            SELECT Demo_Field__c
            FROM Demo_Object__c
            WHERE Id = :recordId
            WITH USER_MODE
            LIMIT 1
        ];

        return records.isEmpty() ? null : records[0].Demo_Field__c;
    }
}