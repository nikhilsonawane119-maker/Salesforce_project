public with sharing class GetAccountOptions {

    public class Output {

        @InvocableVariable
        public String accId;

        @InvocableVariable
        public String accName;
    }

    @InvocableMethod(label='Get Account Options')
    public static List<Output> getAccounts() {

        List<Account> accs = [
            SELECT Id, Name
            FROM Account
            LIMIT 3
        ];

        List<Output> result = new List<Output>();

        for (Account a : accs) {
            Output o = new Output();
            o.accId = a.Id;
            o.accName = a.Name;
            result.add(o);
        }

        return result;
    }
}