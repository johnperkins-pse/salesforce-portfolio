trigger SlackReminderTrigger on Slack_Reminder__e (after insert) {
    
    SlackReminderHandler.processTrigger(Trigger.new);

}