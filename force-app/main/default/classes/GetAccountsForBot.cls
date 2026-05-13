global with sharing class GetAccountsForBot {

    global class Input {
        @InvocableVariable
        global String dummy;
    }

    global class Choice {

        @InvocableVariable(label='Choice Label')
        global String label;

        @InvocableVariable(label='Choice Value')
        global String value;
    }

    @InvocableMethod(label='Get Accounts For Bot')
    global static List<Choice> fetchAccounts(List<Input> inputList) {

        List<Choice> choices = new List<Choice>();

        for (Account acc : [
            SELECT Id, Name
            FROM Account
            LIMIT 5
        ]) {
            Choice c = new Choice();
            c.label = acc.Name;   // shown to user
            c.value = acc.Id;     // stored value
            choices.add(c);
        }

        return choices;
    }
}