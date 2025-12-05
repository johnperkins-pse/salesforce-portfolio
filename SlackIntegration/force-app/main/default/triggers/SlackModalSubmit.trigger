trigger SlackModalSubmit on Slack_Modal_Submit__e (after insert) {

    system.debug('SlackModalSubmit Trigger.New: ' + JSON.serialize(Trigger.New));
    SlackModalSubmitHandler.handleModalSubmits(Trigger.New);
}