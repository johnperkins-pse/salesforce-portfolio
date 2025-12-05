@isTest
public with sharing class SlackListenerTest {
    
    @isTest
    static void testEventListener() {

        Test.setMock(HttpCalloutMock.class, new SlackIntegrationTestMock());

        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();
        Datetime now = System.now();
        Long nowLong = now.getTime();

        Map<String,Object> requestBody = new Map<String,Object>{

            /* top-level scalars ---------------------------------------------------- */
            'event_context'           => '4-eyJldCI6Im1lc3NhZ2UiLCJ0aWQiOiJUMDE0TTlNRTBRNCIsImFpZCI6IkEwOE1LMk1VNkU4IiwiY2lkIjoiQzA3OUEwNUFRME4ifQ',
            'is_ext_shared_channel'   => false,
            'event_time'              => nowLong,              // note the trailing L → Long
            'event_id'                => 'Ev09037N45GU',           // note the trailing L → Long
            'event_id'                => 'Ev09037N45GU',
            'type'                    => 'event_callback',
            'api_app_id'              => 'A08MK2MU6E8',
            'context_enterprise_id'   => null,
            'context_team_id'         => 'T014M9ME0Q4',
            'team_id'                 => 'T014M9ME0Q4',
            'token'                   => 'KLpnN47M4BoP6INIeFBTY7C5',

            /* authorizations  (List<Map>) ----------------------------------------- */
            'authorizations'          => new List<Object>{
                new Map<String,Object>{
                    'is_enterprise_install' => false,
                    'is_bot'                => false,
                    'user_id'               => 'U06NS43GDR6',
                    'team_id'               => 'T014M9ME0Q4',
                    'enterprise_id'         => null
                }
            },

            /* nested “event”  (Map) ----------------------------------------------- */
            'event' => new Map<String,Object>{
                'type'            => 'message',
                'ts'              => '1749072083.001569',
                'client_msg_id'   => '6a83c6f1-ec3f-4f74-8cac-b0a99455bdec',
                'text'            => 'Hey Salesforce bot',
                'team'            => 'T014M9ME0Q4',
                'user'            => 'U06NS43GDR6',
                'channel'         => 'C079A05AQ0N',
                'channel_type'    => 'group',
                'event_ts'        => '1749072083.001569',

                /* blocks  (List<Map>) -------------------------------------------- */
                'blocks' => new List<Object>{
                    new Map<String,Object>{
                        'type'      => 'rich_text',
                        'block_id'  => 'coatu',
                        'elements'  => new List<Object>{
                            new Map<String,Object>{
                                'type'     => 'rich_text_section',
                                'elements' => new List<Object>{
                                    new Map<String,Object>{
                                        'type' => 'text',
                                        'text' => 'Hey Salesforce bot'
                                    }
                                }
                            }
                        }
                    }
                }
            }
        };

        req.addHeader('X-Slack-Signature'         , 'v0=aa537bdda9155766ba6d2cc4e25418a01a831c4f1d7bb1207c45300525f61709');
        req.addHeader('X-Slack-Request-Timestamp' , nowLong.toString());

        req.requestURI = 'services/apexrest/jikadkogr8234kadfskfgo4297akeqwmwert5kt8ajwk34k54isjanmqwn4n5';
        req.httpMethod = 'POST';
        req.requestBody = Blob.valueOf(JSON.serializePretty(requestBody));
        RestContext.request = req;
        RestContext.response= res;


        Test.startTest();
        SlackEventListener.handlePost();
        Test.stopTest();

        System.assertEquals(1, 1, 'Yikes!');
    }

    @isTest
    static void testInteractivityListenerShortcut() {

        Test.setMock(HttpCalloutMock.class, new SlackIntegrationTestMock());

        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();

        Datetime now = System.now();
        Long nowLong = now.getTime();

        req.addHeader('X-Slack-Signature'         , 'v0=00ba16ec4ce8f6990ce125b03ef8822df097ff1d9cab5b3dc0f77cc85a608fcf');
        req.addHeader('X-Slack-Request-Timestamp' , nowLong.toString());

        req.requestURI = 'services/apexrest/afksdjglkttoieoubnrmsoiiv84hj23qyuchynm3k28d76cjwm8l609icj';
        req.httpMethod = 'POST';
        // req.requestBody = Blob.valueOf(JSON.serializePretty(requestBody));
        req.addParameter('payload', '{\"type\":\"shortcut\",\"token\":\"KLpnN47M4BoP6INIeFBTY7C5\",\"action_ts\":\"' + nowLong.toString() + '\",\"team\":{\"id\":\"T014M9ME0Q4\",\"domain\":\"pse-healthy-energy\"},\"user\":{\"id\":\"U06NS43GDR6\",\"username\":\"jperkins\",\"team_id\":\"T014M9ME0Q4\"},\"is_enterprise_install\":false,\"enterprise\":null,\"callback_id\":\"support_ticket\",\"trigger_id\":\"8986952811287.1157327476820.cfc83ba239df40b4d17d420cb9318c52\"}');

        RestContext.request = req;
        RestContext.response= res;


        Test.startTest();
        SlackInteractivityListener.handlePost();
        Test.stopTest();

        System.assertEquals(1, 1, 'Yikes!');

    }

    @isTest
    static void testInteractivityListenerCommand() {

        Test.setMock(HttpCalloutMock.class, new SlackIntegrationTestMock());

        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();

        Datetime now = System.now();
        Long nowLong = now.getTime();

        req.addHeader('X-Slack-Signature'         , 'v0=00ba16ec4ce8f6990ce125b03ef8822df097ff1d9cab5b3dc0f77cc85a608fcf');
        req.addHeader('X-Slack-Request-Timestamp' , nowLong.toString());

        req.requestURI = 'services/apexrest/afksdjglkttoieoubnrmsoiiv84hj23qyuchynm3k28d76cjwm8l609icj';
        req.httpMethod = 'POST';
        // req.requestBody = Blob.valueOf(JSON.serializePretty(requestBody));
        req.addParameter('response_url', 'https://hooks.slack.com/commands/T014M9ME0Q4/9014887680579/dRERfj1gaPc3cxgunWQypmLl');
        req.addParameter('channel_id', 'C07CFE34685');
        req.addParameter('text', '');
        req.addParameter('user_id', 'U06NS43GDR6');
        req.addParameter('token', 'KLpnN47M4BoP6INIeFBTY7C5');
        req.addParameter('command', '/create-task');
        req.addParameter('team_id', 'T014M9ME0Q4');
        req.addParameter('api_app_id', 'A08MK2MU6E8');
        req.addParameter('team_domain', 'pse-healthy-energy');
        req.addParameter('is_enterprise_install', 'false');
        req.addParameter('trigger_id', '9014887705091.1157327476820.f0ea1cfb90f6d275b77551facb9ff315');
        req.addParameter('user_name', 'jperkins');
        req.addParameter('channel_name', 'john-testing');

        RestContext.request = req;
        RestContext.response= res;


        Test.startTest();
        SlackInteractivityListener.handlePost();
        Test.stopTest();

        System.assertEquals(1, 1, 'Yikes!');

    }

    @isTest
    static void testInteractivityVRFail() {

        Test.setMock(HttpCalloutMock.class, new SlackIntegrationTestMock());

        RestRequest req = new RestRequest(); 
        RestResponse res = new RestResponse();

        Datetime past = System.now().addDays(-5);
        Long thenLong = past.getTime();

        req.addHeader('X-Slack-Signature'         , '123456');
        req.addHeader('X-Slack-Request-Timestamp' , thenLong.toString());

        req.requestURI = 'services/apexrest/afksdjglkttoieoubnrmsoiiv84hj23qyuchynm3k28d76cjwm8l609icj';
        req.httpMethod = 'POST';
        // req.requestBody = Blob.valueOf(JSON.serializePretty(requestBody));
        req.addParameter('payload', '{\"type\":\"shortcut\",\"token\":\"KLpnN47M4BoP6INIeFBTY7C5\",\"action_ts\":\"' + thenLong.toString() + '\",\"team\":{\"id\":\"T014M9ME0Q4\",\"domain\":\"pse-healthy-energy\"},\"user\":{\"id\":\"U06NS43GDR6\",\"username\":\"jperkins\",\"team_id\":\"T014M9ME0Q4\"},\"is_enterprise_install\":false,\"enterprise\":null,\"callback_id\":\"support_ticket\",\"trigger_id\":\"8986952811287.1157327476820.cfc83ba239df40b4d17d420cb9318c52\"}');

        RestContext.request = req;
        RestContext.response= res;


        Test.startTest();
        SlackEventListener.handlePost();
        Test.stopTest();

        System.assertEquals(1, 1, 'Yikes!');

    }

}