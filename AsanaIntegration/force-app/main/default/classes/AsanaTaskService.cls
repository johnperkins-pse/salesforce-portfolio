public with sharing class AsanaTaskService {
    
    @future(callout=true)
    public static void createTask(String noteBody, Date dueDate, String ticketType, String ticketName, String submitterEmail) {

        String PAT       = '2/1206770741432013/1210883980974500:195d2bf67e70a476fb9bd3664427852a';
        String workspace = '208393901959704';
        String projectId = '1210706538392347';
        Date dueDateSafe = dueDate ?? Date.today().addDays(7); // Default to 7 days from today if dueDate is null
        String ticketTypeSafe = ticketType ?? 'Other'; // Default to 'Other' if ticketType is null
        String noteBodySafe = noteBody ?? 'No notes provided'; // Default to a placeholder if noteBody is null
        String ticketNameSafe = ticketName ?? 'New Ticket for Finance'; // Default to a placeholder if ticketName is null
        String submitterEmailSafe = submitterEmail ?? 'jperkins@psehealthyenergy.org'; // Default to a placeholder if submitterEmail is null

        Asana_Ticket_Type__mdt ticketTypeRecord = [
            SELECT Id, Project_GID__c, Custom_Field_GID__c, Option_GID__c, Option_Text__c
            FROM Asana_Ticket_Type__mdt 
            WHERE Project_GID__c = :projectId AND Custom_Field_GID__c = '1210707056528145' AND Option_Text__c = :ticketTypeSafe
            LIMIT 1
        ];

        Http http = new Http();
        HttpRequest req = new HttpRequest();
        req.setEndpoint('https://app.asana.com/api/1.0/tasks');
        req.setMethod('POST');
        req.setHeader('Authorization', 'Bearer ' + PAT);
        req.setHeader('Content-Type', 'application/json');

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

        HttpResponse res = http.send(req);
        Map<String, Object> created = (Map<String, Object>) JSON.deserializeUntyped(res.getBody());
        System.debug(created);
    }
}