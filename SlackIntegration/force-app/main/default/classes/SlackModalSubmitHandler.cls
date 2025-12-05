public with sharing class SlackModalSubmitHandler {
    
    public static void handleModalSubmits(List<Slack_Modal_Submit__e> submits) {
        System.debug('SlackModalSubmitHandler handleModalSubmit actions: ' + JSON.serialize(submits));
        for (Slack_Modal_Submit__e sms : submits) {
            handleModalSubmit(sms);
        }
    }

    public static void handleModalSubmit(Slack_Modal_Submit__e submit) {
        Map<String, Object> submitObj = (Map<String,Object>)JSON.deserializeUntyped(submit.Payload__c);
        Map<String, Object> view = (Map<String, Object>)((Map<String, Object>)submitObj.get('view'));
        String callback_id = (String)view.get('callback_id');

        //System.debug('#### CALLBACK_ID: ' + callback_id);

        switch on callback_id {
            when 'supportticketmodal_id' {
                String userId = (String)((Map<String, Object>)submitObj.get('user')).get('id');
                //System.debug('#### USER ID: ' + userId);
                User adminUser = [SELECT Id, FirstName, LastName, Slack_Member_Id__c FROM User WHERE FirstName = 'John' AND LastName = 'Perkins' LIMIT 1];
                //System.debug('ADMIN USER: ' + adminUser);

                Map<String, Object> state = (Map<String, Object>)view.get('state');
                Map<String, Object> values = (Map<String, Object>)state.get('values');
                Map<String, Object> wTfPR = (Map<String, Object>)values.get('wTfPR');
                Map<String, Object> action = (Map<String, Object>)wTfPR.get('plain_text_input_action');
                String subject = (String) action.get('value');

                //System.debug('#### SUBJECT: ' + subject);

                Date weekFromToday = System.today() + 7;
                Task t = new Task(Subject = subject,
                                OwnerId = adminUser.Id,
                                Status = 'Not Started',
                                Priority = 'Normal',
                                ActivityDate = weekFromToday);

                insert t;

                SlackWebAPI.postMessage(adminUser.Slack_Member_Id__c, 'You\'ve been assigned a task! View it here: \n' + Url.getOrgDomainUrl().toExternalForm() + '/' + t.Id);
            }
        }
    }
}