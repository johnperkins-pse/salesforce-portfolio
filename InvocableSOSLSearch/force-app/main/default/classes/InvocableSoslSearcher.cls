global class InvocableSoslSearcher {
    @InvocableMethod(label='Search for a String using SOSL')
    global static List<SearchResult> executeSoslSearch(List<String> searchList) {

        // Process any potentially harmful search strings for security and execute search
        String searchString;
        String searchObject;
        List<String> searchTerms = new List<String>();
        for (String s : searchList) {
            searchTerms.addAll(s.split(', '));
        }
        if (!searchTerms.isEmpty() && searchTerms.size() == 2) {
            searchString = searchTerms[0];
            searchObject = searchTerms[1];
        }
        String safeSearchObject = String.escapeSingleQuotes(searchObject);
        String fields;
        switch on safeSearchObject {
            when 'Account', 'Opportunity' {
                fields = '(Id, Name) LIMIT 1';
            }
            when 'Contact' {
                fields = '(Id, FullName) LIMIT 1';
            }
            when 'Project' {
                fields = '(Id, Full_Project_Name__c) LIMIT 1';
            }
            when null {
                System.debug('No search object included in the search. Check your call to InvocableSoslSearcher and include the SObject you are searching.');
                return null;
            }
            when else {
                System.debug('SObject not found in SearchResults class (' + safeSearchObject + '). Check your spelling or install custom metadata.');
                return null;
            }
        }
        String searchQuery = 'Find :searchString IN ALL FIELDS RETURNING ' + safeSearchObject + ' ' + fields;
        List<List<SObject>> results = Search.query(searchQuery);
        
        // Process search results into Invocable Variables
        SObject rec;
        SearchResult sr = new SearchResult();
        List<SearchResult> searchResults = new List<SearchResult>();
        if (!results.isEmpty() && !results[0].isEmpty()) {
            rec = results[0][0];
            sr.recId = rec.Id;
            switch on rec {
                when Account a {
                    sr.recName = a.Name;
                }
                when Opportunity o {
                    sr.recName = o.Name;
                }
                when Contact c {
                    sr.recName = c.FirstName + c.LastName;
                } 
                when Project__c p {
                    sr.recName = p.Full_Project_Name__c;
                }
                when null {
                    System.debug('SObject not found in SearchResults class (' + safeSearchObject + '). Check your spelling or install custom metadata.');
                    return null;
                }
                when else {
                    System.debug('SObject not found in SearchResults class (' + safeSearchObject + '). Check your spelling or install custom metadata.');
                    return null;
                }
            }
        }
        searchResults.add(sr);
        return searchResults;
    }
    global class SearchResult {
        // Invocable variables for the Id and Name of the sObject record found in the search
        @InvocableVariable(label='Record Id')
        global Id recId;

        @InvocableVariable(label='Record Name')
        global string recName;
    }
}