public class CaseSearch {
    @InvocableMethod(label = 'CaseSearch')
    public static List<List<Id>> getCases(){
        List<Id> result = new List<Id>();
        
        List<Case> cases = [SELECT Id FROM Case WHERE Priority='High' ORDER BY CreatedDate DESC LIMIT 5];

        for(Case c: cases) {
            result.add(c.Id);
        }
        
        return new List<List<Id>>{result};
    }
    
}