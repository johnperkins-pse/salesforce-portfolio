public with sharing class SlackReminderHandler {

    public static void processTrigger(List<Slack_Reminder__e> reminders) {
        for (Slack_Reminder__e sr : reminders) {
            String reminderType = sr.Reminder_Type__c;
            switch on reminderType {
                when 'Task Digest' {
                    handleTaskDigest(sr.User_Ids__c);
                }
                when else {
                    System.debug('#### INVALID REMINDER TYPE: ' + reminderType + ' VALID TYPE(S): "Task Digest"');
                }
            }
        }
    }

    public static void handleTaskDigest(String idString) {

        Set<String> idStringSet = new Set<String>(idString.split(','));
        List<Task> tasks = [SELECT Id, OwnerId, Subject, ActivityDate FROM Task WHERE OwnerId IN :idStringSet ORDER BY OwnerId];

        Map<Id, Set<Id>> taskOwnerMap = new Map<Id, Set<Id>>();

        for (Task t : tasks) {
            // Lazily create the Set<Id> for this owner
            if (!taskOwnerMap.containsKey(t.OwnerId)) {
                taskOwnerMap.put(t.OwnerId, new Set<Id>());
            }
            // Add the current task to that owner’s set
            taskOwnerMap.get(t.OwnerId).add(t.Id);
        }

        // System.debug('#### FINAL TASK OWNER MAP: ' + taskOwnerMap);

        for (User u : [SELECT Id, Slack_Member_Id__c FROM User WHERE Id in :taskOwnerMap.keySet()]) {

            if (u.Slack_Member_Id__c == null) {
                continue;
            }
            SlackBlockKit.Layout layout = new SlackBlockKit.Layout();
            SlackBlockKit.Section headerSection = new SlackBlockKit.Section();

            String headerSectionText = 
            '*Weekly Task Digest*\n' + 
            'You have ' + taskOwnerMap.get(u.Id).size().toString() + ' open Tasks in Salesforce';
            headerSection.text = new SlackBlockKit.Text('mrkdwn', headerSectionText);
            layout.addBlock(headerSection);
            
            layout.addBlock(new SlackBlockKit.Divider());            

            for (Task task : tasks) {
                // TODO: figure out how to add sections to body
                if (task.OwnerId == u.Id) {
                    if (layout.blocks.size() >= 48 ) {
                        SlackWebAPI.postMessage(u.Slack_Member_Id__c, 'Salesforce Task Digest', layout);
                        layout.blocks.clear();
                    }
                    SlackBlockKit.Section taskSection = new SlackBlockKit.Section();
                    String taskSectionText = 
                    'Task Details: ' + task.Subject + '\n' +
                    'Task Due Date: ' + task.ActivityDate?.format() + '\n' +
                    'Link to Task: ' + Url.getOrgDomainUrl().toExternalForm() + '/' + task.Id;
                    taskSection.Text = new SlackBlockKit.Text('mrkdwn', taskSectionText);
                    layout.addBlock(taskSection);
                    layout.addBlock(new SlackBlockKit.Divider());
                }
            }

            System.debug('#### BLOCKS SIZE: ' + layout.blocks.size());
            if (layout.blocks.isEmpty()) {
                return;
            }
            SlackWebAPI.postMessage(u.Slack_Member_Id__c, 'Salesforce Task Digest', layout);
        }
    }
}