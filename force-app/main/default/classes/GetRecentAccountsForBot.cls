public with sharing class GetRecentAccountsForBot {

    public class Input {
        @InvocableVariable(required=true)
        public Integer recordCount;
    }

    public class Output {
        @InvocableVariable
        public String accountNames;
    }

    @InvocableMethod(label='Get Recent Accounts')
    public static List<Output> getAccounts(List<Input> inputs) {

        Integer countRecords = inputs[0].recordCount;

        List<Account> accList = [
            SELECT Name 
            FROM Account 
            ORDER BY CreatedDate DESC 
            LIMIT :countRecords
        ];

        String names = '';

        for(Account acc : accList) {
            names += acc.Name + ', ';
        }

        Output result = new Output();
        result.accountNames = names;

        return new List<Output>{ result };
    }
}