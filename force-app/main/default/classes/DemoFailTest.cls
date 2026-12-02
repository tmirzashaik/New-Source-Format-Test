@isTest
private class DemoFailTest {

    @TestSetup
    static void setup() {
        Demo_Object__c rec = new Demo_Object__c(Demo_Field__c = 'Initial Value');
        insert rec;
    }

    // This test passes. It also gives DemoFieldService full code coverage,
    // so the ONLY thing that fails the deployment is the test below.
    @isTest
    static void shouldGetFieldValue() {
        Demo_Object__c rec = [SELECT Id FROM Demo_Object__c LIMIT 1];

        Test.startTest();
        String value = DemoFieldService.getDemoFieldValue(rec.Id);
        Test.stopTest();

        System.assertEquals('Initial Value', value, 'Field value should match the inserted value');
    }

    // This test FAILS on purpose. It is the one to show in the demo.
    @isTest
    static void shouldFail() {
        Demo_Object__c rec = [SELECT Id FROM Demo_Object__c LIMIT 1];

        Test.startTest();
        DemoFieldService.updateDemoField(new Set<Id>{ rec.Id }, 'Updated Value');
        Test.stopTest();

        Demo_Object__c result = [SELECT Demo_Field__c FROM Demo_Object__c WHERE Id = :rec.Id];

        // Deliberately wrong expected value. Actual value is 'Updated Value'.
        System.assertEquals(
            'Wrong Value',
            result.Demo_Field__c,
            'Demo failure: Demo_Field__c does not match the expected value'
        );
    }
}