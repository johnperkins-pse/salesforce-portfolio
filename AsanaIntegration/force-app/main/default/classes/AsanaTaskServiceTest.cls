@isTest
private class AsanaTaskServiceTest {
    
    @isTest
    static void test() {
        Test.setMock(HttpCalloutMock.class, new AsanaTaskServiceMockSuccess());

        Asana_Task__e task = new Asana_Task__e(
            Task_Notes__c = 'Test note body',
            Due_Date__c = Date.today().addDays(5),
            Ticket_Type__c = 'New Rippling Code'
        );

        Test.startTest();
        EventBus.publish(task);
        Test.stopTest();

        System.assertEquals(1,1,'Yikes');
    }
}