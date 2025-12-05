public with sharing class SlackShortcutHandler {

    public static void handleShortcuts(List<Slack_Shortcut__e> shortcuts) {
        for (Slack_Shortcut__e s: shortcuts) {
            switch on s.Shortcut_Name__c {
                when 'support_ticket' {
                    handleSupportTicket(s);
                }
            }
        }
    }

    public static void handleSupportTicket(Slack_Shortcut__e shortcut) {
        Map<String, Object> shortcutObj = (Map<String, Object>)JSON.deserializeUntyped(shortcut.Payload__c);
        String triggerId = (String)shortcutObj.get('trigger_id');

        SlackBlockKit.View supportTicketModal = new SlackBlockKit.View();
        supportTicketModal.callback_id = 'supportticketmodal_id';
        supportTicketModal.title = new SlackBlockKit.Text('plain_text', 'Submit a Support Ticket');
        supportTicketModal.submit = new SlackBlockKit.Text('plain_text', 'Submit Ticket');
        supportTicketModal.close = new SlackBlockKit.Text('plain_text', 'Cancel');

        SlackBlockKit.Input input = new SlackBlockKit.Input();
        input.element = new SlackBlockKit.Element('plain_text_input', 'plain_text_input_action');
        input.label = new SlackBlockKit.Text('Please Describe Your Issue');

        supportTicketModal.addBlock(input);

        SlackWebAPI.openView(triggerId, supportTicketModal);
    }

}