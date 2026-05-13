global with sharing class SearchAccountsForBot {

    global class Input {
        @InvocableVariable(required=true)
        public String searchText;
    }

    // This class structure is what the Bot uses to build buttons
    global class AccountChoice {
        @InvocableVariable
        public String label; // This will show on the button
        @InvocableVariable
        public String value; // This will be saved to the variable
    }

    @InvocableMethod(label='Search Accounts')
    public static List<List<AccountChoice>> searchAccounts(List<Input> inputs) {
        String text = inputs[0].searchText;
        
        // Fuzzy search logic using LIKE
        List<Account> accList = [
            SELECT Id, Name 
            FROM Account 
            WHERE Name LIKE :('%' + text + '%') 
            LIMIT 5
        ];

        List<AccountChoice> choices = new List<AccountChoice>();
        for (Account acc : accList) {
            AccountChoice wrapper = new AccountChoice();
            wrapper.label = acc.Name;
            wrapper.value = acc.Id;
            choices.add(wrapper);
        }

        return new List<List<AccountChoice>> { choices };
    }
}