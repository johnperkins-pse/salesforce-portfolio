public with sharing class SlackSlashCommandHandler {

    public static void handleSlashCommands(List<Slack_Slash_Command__e> commands) {
        for (Slack_Slash_Command__e c: commands) {
            switch on c.Slash_Command__c {
                when '/create-task' {
                    System.debug('/create-task slash command executed!');
                }
            }
        }
    }
}