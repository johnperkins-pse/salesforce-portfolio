public with sharing class SlackService {

    public static void howCanIHelp(String botUserId, SlackObjects.Message message) {
        if (message.user != botUserId && message.text.containsIgnoreCase('Salesforce Bot')) {
            SlackWebAPI.replyToMessage(message.channel, message.ts, 'Hello! :wave: How can I help?');
        }
    }

    public static void homeTabPublish(SlackObjects.Message message) {
        String template = [SELECT Id, Block_Kit_JSON__c FROM Slack_Block_Kit_Template__c WHERE Name='App Home Page'][0].Block_Kit_JSON__c;

        SlackWebAPI.publishView(message.user, template);
    }

    public static void blockKitReaction(SlackObjects.Message message) {
        if (message.text.containsIgnoreCase('show me what you can do')) {
            SlackBlockKit.Layout layout = new SlackBlockKit.Layout();

            SlackBlockKit.Section headerSection = new SlackBlockKit.Section();
            headerSection.text = new SlackBlockKit.Text('mrkdwn', 'Did someone ask to see what this app can do?');

            layout.addBlock(headerSection);
            layout.addBlock(new SlackBlockKit.Divider());

            SlackBlockKit.Section imageSection = new SlackBlockKit.Section();

            String imageSectionText =
            ':tada:  This is a *sample* of what can be done with the PSE Salesforce app.\n' +
            ':eyes:  Add me to a channel with *@PSE Salesforce*\n' +
            ':ballot_box_with_ballot:  Please let me know if you have any feedback, questions, or concerns.';

            imageSection.text = new SlackBlockKit.Text('mrkdwn', imageSectionText);

            layout.addBlock(imageSection);
            layout.addBlock(new SlackBlockKit.Divider());

            SlackBlockKit.Actions actions = new SlackBlockKit.Actions();

            SlackBlockKit.Button goodWork = new SlackBlockKit.Button();
            goodWork.text = new SlackBlockKit.Text('plain_text', 'You\'re doing great!');
            goodWork.value = 'action-great-value';
            goodWork.action_id = 'action-great-id';
            actions.addAction(goodWork);

            SlackBlockKit.Button feedback = new SlackBlockKit.Button();
            feedback.text = new SlackBlockKit.Text('plain_text', 'I have some feedback...');
            feedback.value = 'action-feedback-value';
            feedback.action_id = 'action-feedback-id';
            actions.addAction(feedback);

            layout.addBlock(actions);

            system.debug('*** layout: ' + JSON.serialize(layout));

            SlackWebAPI.postMessage(message.channel, 'Pssst... Check this out!', layout);
        }
    }
}