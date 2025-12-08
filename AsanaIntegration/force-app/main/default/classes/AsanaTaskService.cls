public with sharing class AsanaTaskService {
    
    @future(callout=true)
    public static void createTask(String noteBody, Date dueDate, String ticketType, String ticketName, String submitterEmail) {

        // probably better to create custom settings for this in the long term but it works for now
        String PAT       = 'PERSONAL ACCESS TOKEN';
        String workspace = 'WORKSPACE ID';
        String projectId = 'PROJECT ID';
        Date dueDateSafe = dueDate ?? Date.today().addDays(7); // Default to 7 days from today if dueDate is null
        String ticketTypeSafe = ticketType ?? 'Other'; // Default to 'Other' if ticketType is null
        String noteBodySafe = noteBody ?? 'No notes provided'; // Default to a placeholder if noteBody is null
        String ticketNameSafe = ticketName ?? 'ticketName'; // Default to a placeholder if ticketName is null
        String submitterEmailSafe = submitterEmail ?? 'EMAIL'; // Default to a placeholder if submitterEmail is null

        // query for the custom metadata type record with the dropdown value that matches the ticket type passed in via the trigger
        Asana_Ticket_Type__mdt ticketTypeRecord = [
            SELECT Id, Project_GID__c, Custom_Field_GID__c, Option_GID__c, Option_Text__c
            FROM Asana_Ticket_Type__mdt 
            WHERE Project_GID__c = :projectId AND Custom_Field_GID__c = 'GID' AND Option_Text__c = :ticketTypeSafe
            LIMIT 1
        ];

        // boilerplate code for creating a HTTP callout in Apex
        Http http = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://app.asana.com/api/1.0/tasks');
        req.setMethod('POST');
        req.setHeader('Authorization', 'Bearer ' + PAT);
        req.setHeader('Content-Type', 'application/json');

        // standard structure for creating a JSON body for a HTTP callout
        Map<String, Object> data = new Map<String, Object>{
            'workspace' => workspace,
            'name'      => ticketNameSafe,
            'html_notes'     => noteBodySafe,
            'due_on'    => dueDateSafe,
            'followers' => new List<String>{ submitterEmailSafe },
            'custom_fields' => new Map<String, Object>{
              '1210707056528145' => ticketTypeRecord.Option_GID__c
            },
            'projects'  => new List<String>{ projectId }
        };
        req.setBody(JSON.serialize(new Map<String, Object>{ 'data' => data }));

        // send the callout
        HttpResponse res = http.send(req);

        // capture and display the return data from the callout
        Map<String, Object> created = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
        System.debug(created);
    }
}