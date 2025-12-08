trigger AsanaTaskTrigger on Asana_Task__e (after insert) {
    for (Asana_Task__e event : Trigger.new) {
        // Call the service to create a task in Asana
        AsanaTaskService.createTask(event.Task_Notes__c, event.Due_Date__c, event.Ticket_Type__c, event.Ticket_Name__c, event.Submitter_Email__c);
    }
}