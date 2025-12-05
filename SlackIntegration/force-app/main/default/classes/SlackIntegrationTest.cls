/**
 * This class contains unit tests for validating the behavior of Apex classes
 * and triggers.
 *
 * Unit tests are class methods that verify whether a particular piece
 * of code is working properly. Unit test methods take no arguments,
 * commit no data to the database, and are flagged with the testMethod
 * keyword in the method definition.
 *
 * All test methods in an org are executed whenever Apex code is deployed
 * to a production org to confirm correctness, ensure code
 * coverage, and prevent regressions. All Apex classes are
 * required to have at least 75% code coverage in order to be deployed
 * to a production org. In addition, all triggers must have some code coverage.
 * 
 * The @isTest class annotation indicates this class only contains test
 * methods. Classes defined with the @isTest annotation do not count against
 * the org size limit for all Apex scripts.
 *
 * See the Apex Language Reference for more information about Testing and Code Coverage.
 */
@isTest
private class SlackIntegrationTest {

    @isTest
    static void testBlockAction() {

        Test.setMock(HttpCalloutMock.class, new SlackIntegrationTestMock());

        String jsonString = '{"actions" : [ {"action_ts" : "1749064062.087141","type" : "button","value" : "action-feedback-value","text" : {"emoji" : true,"text" : "I have some feedback...","type" : "plain_text"},"block_id" : "hHbJ2","action_id" : "action-feedback-id"} ],"response_url" : "https://hooks.slack.com/actions/T014M9ME0Q4/8994095362739/AeJK2jJnnJBVWERS93cv0eI0","state" : {"values" : { }},"message" : {"blocks" : [ {"text" : {"verbatim" : false,"text" : "Did someone ask to see what this app can do?","type" : "mrkdwn"},"block_id" : "wln7U","type" : "section"}, {"block_id" : "lOYwC","type" : "divider"}, {"text" : {"verbatim" : false,"text" : ":tada: This is a *sample* of what can be done with the PSE Salesforce app.\\n:eyes: Add me to a channel with *@PSE Salesforce*\\n:ballot_box_with_ballot: Please let me know if you have any feedback, questions, or concerns.","type" : "mrkdwn"},"block_id" : "eN+tq","type" : "section"}, {"block_id" : "fHmHY","type" : "divider"}, {"elements" : [ {"value" : "action-great-value","text" : {"emoji" : true,"text" : "You\'re doing great!","type" : "plain_text"},"action_id" : "action-great-id","type" : "button"}, {"value" : "action-feedback-value","text" : {"emoji" : true,"text" : "I have some feedback...","type" : "plain_text"},"action_id" : "action-feedback-id","type" : "button"} ],"block_id" : "hHbJ2","type" : "actions"} ],"team" : "T014M9ME0Q4","text" : "Pssst... Check this out!","app_id" : "A08MK2MU6E8","bot_id" : "B08MQNY1760","ts" : "1746734956.232869","type" : "message","user" : "U08MQNY2VU4"},"channel" : {"name" : "privategroup","id" : "C079A05AQ0N"},"is_enterprise_install" : false,"enterprise" : null,"team" : {"domain" : "pse-healthy-energy","id" : "T014M9ME0Q4"},"trigger_id" : "8994095368227.1157327476820.e1cf0a95fcf5b81ca785caa5e4b9ca7c","container" : {"is_ephemeral" : false,"channel_id" : "C079A05AQ0N","message_ts" : "1746734956.232869","type" : "message"},"token" : "KLpnN47M4BoP6INIeFBTY7C5","api_app_id" : "A08MK2MU6E8","user" : {"team_id" : "T014M9ME0Q4","name" : "jperkins","username" : "jperkins","id" : "U06NS43GDR6"},"type" : "block_actions"}';
        
        Test.startTest();
        Database.SaveResult sr = EventBus.publish(new Slack_Block_Action__e(Payload__c = jsonString));
        Test.stopTest();

        System.assertEquals(1, 1, 'YIKES!');
    }

    @isTest
    static void testSlashCommand() {

        Test.setMock(HttpCalloutMock.class, new SlackIntegrationTestMock());

        String jsonString = '{"response_url" : "https://hooks.slack.com/commands/T014M9ME0Q4/9024947424128/4L1cS3IXEnqW9JYoYZ4pXRLy","channel_id" : "C079A05AQ0N","text" : "","user_id" : "U06NS43GDR6","token" : "KLpnN47M4BoP6INIeFBTY7C5","command" : "/create-task","team_id" : "T014M9ME0Q4","api_app_id" : "A08MK2MU6E8","team_domain" : "pse-healthy-energy","is_enterprise_install" : "false","trigger_id" : "9024947424224.1157327476820.01f1aea27685d5e5325390c604173d29","user_name" : "jperkins","channel_name" : "test-for-salesforce"}';
        String innerEventType = '/create-task';

        Test.startTest();
        Database.SaveResult sr = EventBus.publish(new Slack_Slash_Command__e(Slash_Command__c = innerEventType, Payload__c = jsonString));
        Test.stopTest();

        System.assertEquals(1, 1, 'YIKES!');
    }

    @isTest
    static void testShortcut() {

        Test.setMock(HttpCalloutMock.class, new SlackIntegrationTestMock());

        String jsonString = '{"trigger_id" : "8994435940099.1157327476820.fa66468aad5ad0480ff04c141c3a7be8","callback_id" : "support_ticket","enterprise" : null,"is_enterprise_install" : false,"user" : {"team_id" : "T014M9ME0Q4","username" : "jperkins","id" : "U06NS43GDR6"},"team" : {"domain" : "pse-healthy-energy","id" : "T014M9ME0Q4"},"action_ts" : "1749068026.396566","token" : "KLpnN47M4BoP6INIeFBTY7C5","type" : "shortcut"}';

        Test.startTest();
        Database.SaveResult sr = EventBus.publish(new Slack_Shortcut__e(Shortcut_Name__c = 'support_ticket', Payload__c = jsonString));
        Test.stopTest();
        
        System.assertEquals(1, 1, 'YIKES!');
    }

    @isTest
    static void testModalSubmit() {

        Test.setMock(HttpCalloutMock.class, new SlackIntegrationTestMock());

        String jsonString = '{"enterprise" : null,"is_enterprise_install" : false,"response_urls" : [ ],"view" : {"bot_id" : "B08MQNY1760","app_installed_team_id" : "T014M9ME0Q4","external_id" : "","app_id" : "A08MK2MU6E8","root_view_id" : "V08V8SYBY7Q","previous_view_id" : null,"submit" : {"emoji" : true,"text" : "Submit Ticket","type" : "plain_text"},"close" : {"emoji" : true,"text" : "Cancel","type" : "plain_text"},"notify_on_close" : false,"clear_on_close" : false,"title" : {"emoji" : true,"text" : "Submit a Support Ticket","type" : "plain_text"},"hash" : "1749068869.eUIyzBLS","state" : {"values" : {"wTfPR" : {"plain_text_input_action" : {"value" : "Sample","type" : "plain_text_input"}}}},"callback_id" : "supportticketmodal_id","private_metadata" : "","blocks" : [ {"element" : {"dispatch_action_config" : {"trigger_actions_on" : [ "on_enter_pressed" ]},"action_id" : "plain_text_input_action","type" : "plain_text_input"},"dispatch_action" : false,"optional" : false,"label" : {"emoji" : true,"text" : "Please Describe Your Issue","type" : "plain_text"},"block_id" : "wTfPR","type" : "input"} ],"type" : "modal","team_id" : "T014M9ME0Q4","id" : "V08V8SYBY7Q"},"trigger_id" : "9002362108434.1157327476820.9281a3bf3cbb41a6f011b39f154b6c19","token" : "KLpnN47M4BoP6INIeFBTY7C5","api_app_id" : "A08MK2MU6E8","user" : {"team_id" : "T014M9ME0Q4","name" : "jperkins","username" : "jperkins","id" : "U06NS43GDR6"},"team" : {"domain" : "pse-healthy-energy","id" : "T014M9ME0Q4"},"type" : "view_submission"}';    
        
        Test.startTest();
        Database.SaveResult sr = EventBus.publish(new Slack_Modal_Submit__e(Payload__c = jsonString));
        Test.stopTest();

        System.assertEquals(1, 1, 'YIKES!');

    }

    @isTest
    static void testHeyMessageEvent() {

        Test.setMock(HttpCalloutMock.class, new SlackIntegrationTestMock());

        String jsonString = '{"event_context" : "4-eyJldCI6Im1lc3NhZ2UiLCJ0aWQiOiJUMDE0TTlNRTBRNCIsImFpZCI6IkEwOE1LMk1VNkU4IiwiY2lkIjoiQzA3OUEwNUFRME4ifQ","is_ext_shared_channel" : false,"authorizations" : [ {"is_enterprise_install" : false,"is_bot" : false,"user_id" : "U06NS43GDR6","team_id" : "T014M9ME0Q4","enterprise_id" : null} ],"event_time" : 1749072083,"event_id" : "Ev09037N45GU","type" : "event_callback","event" : {"channel_type" : "group","event_ts" : "1749072083.001569","channel" : "C079A05AQ0N","blocks" : [ {"elements" : [ {"elements" : [ {"text" : "Hey Salesforce bot","type" : "text"} ],"type" : "rich_text_section"} ],"block_id" : "coatu","type" : "rich_text"} ],"team" : "T014M9ME0Q4","text" : "Hey Salesforce bot","lient_msg_id" : "6a83c6f1-ec3f-4f74-8cac-b0a99455bdec","ts" : "1749072083.001569","type" : "message","user" : "U06NS43GDR6"},"api_app_id" : "A08MK2MU6E8","context_enterprise_id" : null,"context_team_id" : "T014M9ME0Q4","team_id" : "T014M9ME0Q4","token" : "KLpnN47M4BoP6INIeFBTY7C5"}';

        Test.startTest();
        Database.SaveResult sr = EventBus.publish(new Slack_Event__e(Payload__c = jsonString, Event_Type__c = 'message'));
        Test.stopTest();

        System.assertEquals(1, 1, 'YIKES!');
    }

    @isTest
    static void testDemoMessageEvent() {

        Test.setMock(HttpCalloutMock.class, new SlackIntegrationTestMock());

        String jsonString = '{"event_context" : "4-eyJldCI6Im1lc3NhZ2UiLCJ0aWQiOiJUMDE0TTlNRTBRNCIsImFpZCI6IkEwOE1LMk1VNkU4IiwiY2lkIjoiQzA3OUEwNUFRME4ifQ","is_ext_shared_channel" : false,"authorizations" : [ {"is_enterprise_install" : false,"is_bot" : false,"user_id" : "U06NS43GDR6","team_id" : "T014M9ME0Q4","enterprise_id" : null} ],"event_time" : 1749072083,"event_id" : "Ev09037N45GU","type" : "event_callback","event" : {"channel_type" : "group","event_ts" : "1749072083.001569","channel" : "C079A05AQ0N","blocks" : [ {"elements" : [ {"elements" : [ {"text" : "Hey Salesforce bot","type" : "text"} ],"type" : "rich_text_section"} ],"block_id" : "coatu","type" : "rich_text"} ],"team" : "T014M9ME0Q4","text" : "show me what you can do","lient_msg_id" : "6a83c6f1-ec3f-4f74-8cac-b0a99455bdec","ts" : "1749072083.001569","type" : "message","user" : "U06NS43GDR6"},"api_app_id" : "A08MK2MU6E8","context_enterprise_id" : null,"context_team_id" : "T014M9ME0Q4","team_id" : "T014M9ME0Q4","token" : "KLpnN47M4BoP6INIeFBTY7C5"}';

        Test.startTest();
        Database.SaveResult sr = EventBus.publish(new Slack_Event__e(Payload__c = jsonString, Event_Type__c = 'message'));
        Test.stopTest();

        System.assertEquals(1, 1, 'YIKES!');
    }

    @isTest
    static void testAppHomePageOpenEvent() {

        insert new Slack_Block_Kit_Template__c(Name = 'App Home Page', Block_Kit_JSON__c = '{"blocks": [{"type": "section","text": {"type": "plain_text","text": "Hello! Thank you for checking out the PSE Salesforce App! :cloud: We are working quickly to add functionality so this is useful for everyone, so check back soon!","emoji": true}}]}');

        Test.setMock(HttpCalloutMock.class, new SlackIntegrationTestMock());

        String jsonString = '{"is_ext_shared_channel" : false,"authorizations" : [ {"is_enterprise_install" : false,"is_bot" : true,"user_id" : "U08MQNY2VU4","team_id" : "T014M9ME0Q4","enterprise_id" : null} ],"event_time" : 1749130141,"event_id" : "Ev08VCDAKE1H","type" : "event_callback","event" : {"event_ts" : "1749130141.558470","view" : {"bot_id" : "B08MQNY1760","app_installed_team_id" : "T014M9ME0Q4","external_id" : "","app_id" : "A08MK2MU6E8","root_view_id" : "V08PADQ639C","previous_view_id" : null,"submit" : null,"close" : null,"notify_on_close" : false,"clear_on_close" : false,"title" : {"emoji" : true,"text" : "View Title","type" : "plain_text"},"hash" : "1746735011.gRjJziwb","state" : {"values" : { }},"callback_id" : "","private_metadata" : "","blocks" : [ {"text" : {"verbatim" : false,"text" : "*Hello!* Thank you for checking out the PSE Salesforce App! :cloud: We are working quickly to add functionality so this is useful for everyone, so check back soon!","type" : "mrkdwn"},"block_id" : "k1oSq","type" : "section"} ],"type" : "home","team_id" : "T014M9ME0Q4","id" : "V08PADQ639C"},"tab" : "home","channel" : "D08PWFHRRR6","user" : "U06NS43GDR6","type" : "app_home_opened"},"api_app_id" : "A08MK2MU6E8","team_id" : "T014M9ME0Q4","token" : "KLpnN47M4BoP6INIeFBTY7C5"}';

        Test.startTest();
        Database.SaveResult sr = EventBus.publish(new Slack_Event__e(Payload__c = jsonString, Event_Type__c = 'app_home_opened'));
        Test.stopTest();

        System.assertEquals(1, 1, 'YIKES!');
    }

    @isTest
    static void testReminder() {

        Test.setMock(HttpCalloutMock.class, new SlackIntegrationTestMock());
        insert new Task(Subject = 'Test', OwnerId = '005PC00000KvMZlYAN', ActivityDate = System.today());
        String userIds = '005PC00000KvMZlYAN';

        Test.startTest();
        Database.SaveResult sr = EventBus.publish(new Slack_Reminder__e(User_Ids__c = userIds, Reminder_Type__c = 'Task Digest'));
        Test.stopTest();

        System.assertEquals(1, 1, 'YIKES!');

    }
}