public with sharing class ListToSetConverter {
    
    @InvocableMethod(label='Convert List to Set for Deduplication')
    public static List<List<SObject>> convertListToSet(List<List<SObject>> objs) {
        
        Set<SObject> singleSet = new Set<SObject>();
        Set<Set<SObject>> returnSet = new Set<Set<SObject>>();
        List<List<SObject>> returnList = new List<List<SObject>>();

        for (List<SObject> l : objs) {
            singleSet.addAll(l);
            returnSet.add(singleSet);
        }

        returnSet.remove(null);

        for (Set<SObject> s : returnSet) {
            List<SObject> singleList = new List<SObject>(s);
            returnList.add(singleList);
        }
        
        return returnList;
    }
}