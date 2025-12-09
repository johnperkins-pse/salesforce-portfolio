public with sharing class InvocableSoslSearcher {

    // invocablemethod decoration allows this method to surface in Flows
    @InvocableMethod(label='Search for a String using SOSL')
    global static List<SearchResult> executeSoslSearch(List<String> searchList) {

        // Process any potentially harmful search strings for security and execute search
        String searchString;
        String searchObject;
        List<String> searchTerms = new List<String>();
        
         // flow passes in a comma-separated string, but Apex has to process it as a list
        for (String s : searchList) {
            searchTerms.addAll(s.split(', '));
        }

        // should only be the name to search for and the object to search in
        if (!searchTerms.isEmpty() && searchTerms.size() == 2) {
            searchString = searchTerms[0];
            searchObject = searchTerms[1];
        }

        // escape single quotes to prevent any harmful query injection
        String safeSearchObject = String.escapeSingleQuotes(searchObject);
        
        // assemble the fields that the sosl query needs to return
        String fields;
        switch on safeSearchObject {
            when 'Account', 'Opportunity' {
                fields = '(Id, Name) LIMIT 1';
            }
            when 'Contact' {
                fields = '(Id, FullName) LIMIT 1';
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

        // dynamic sosl with object and fields created in the class
        String searchQuery = 'Find :searchString IN ALL FIELDS RETURNING ' + safeSearchObject + ' ' + fields;
        List<List<SObject>> results = Search.query(searchQuery);
        
        // Process search results into SearchResult apex object with invocable variables 
        SObject rec;
        List<SearchResult> searchResults = new List<SearchResult>();
        if (!results.isEmpty() && !results[0].isEmpty()) {
            rec = results[0][0];
            switch on rec {
                when Account a { // switch on SObject Type 
                    searchResults.add(new SearchResult(a.Id, a.Name));
                }
                when Opportunity o {
                    searchResults.add(new SearchResult(a.Id, a.Name));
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
        return searchResults;
    }
    public class SearchResult {
        // Invocable variables for the Id and Name of the sObject record found in the search
        @InvocableVariable(label='Record Id')
        global Id recId;

        @InvocableVariable(label='Record Name')
        global string recName;

        public SearchResult(Id recId, String recName) {
            this.recId = recId;
            this.recName = recName;
        }
    }
}