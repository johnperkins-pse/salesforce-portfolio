@isTest
private class InvocableSoslSearcherTest {
    
    @TestSetup
    static void makeData(){
        
        // Create Account
        Account acc = new Account(Name = 'Test Account');
        insert acc;

        // Create Opportunity
        Opportunity opp = new Opportunity(Name = 'Test Opportunity', CloseDate = Date.today() + 7, StageName = 'Closed Won', AccountId = acc.Id);
        insert opp;

        // Create Contact
        Contact con = new Contact(FirstName = 'Test', LastName = 'Contact', AccountId = acc.Id);
        insert con;

        // Create Project__c
        Project__c prj = new Project__c(Full_Project_Name__c = 'Test Project', Account__c = acc.Id);
        insert prj;
    }

    @IsTest static void testAccountSearch() {
        
        List<String> searchTerms = new List<String>();
        searchTerms.add('Test, Account');

        Test.startTest();
        List<InvocableSoslSearcher.SearchResult> searchResults = InvocableSoslSearcher.executeSoslSearch(searchTerms);
        Test.stopTest();

        System.Assert.areEqual(1, searchResults.size(), 'Expected 1 sosl search result');
    }
}