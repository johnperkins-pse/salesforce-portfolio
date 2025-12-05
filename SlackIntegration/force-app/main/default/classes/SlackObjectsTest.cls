@IsTest
private class SlackObjectsTest {
    @IsTest static void coverDtos() {
        // Authorization
        SlackObjects.Authorization a = new SlackObjects.Authorization();
        a.is_bot = true;
        a.is_enterprise_install = false;
        a.user_id = '3333';
        a.team_id = '4444';
        a.enterprise_id = '5555';
        System.assertEquals(true, a.is_bot, 'Yikes!');

        // Message
        SlackObjects.Message m = new SlackObjects.Message();
        m.text = 'Ping';
        m.channel = 'aaaa';
        m.channel_type = 'bbbb';
        m.client_msg_id = '1111';
        m.event_ts = System.now().getTime().toString();
        m.team = '1234';
        m.ts = '5672';
        m.user = 'tttt';
        m.type = 'gaafg';
        m.client_msg_id = 'gty456';
        System.assertEquals('Ping', m.text, 'Yikes!');

        // OuterEvent
        SlackObjects.OuterEvent evt = new SlackObjects.OuterEvent();
        evt.type = 'event_callback';
        evt.api_app_id = '1234';
        evt.event_id = '5678';
        evt.event_time = System.now().getTime();
        evt.event_context = '2468';
        evt.team_id = '1357';
        evt.token = '0000';
        System.assertEquals('event_callback', evt.type, 'Yikes!');
    }
}
