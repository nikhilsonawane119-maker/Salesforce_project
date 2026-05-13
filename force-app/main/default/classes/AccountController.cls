public with sharing class AccountController {
    
    @AuraEnabled
    public static void createAccount(Account accData) {
        if(accData == null){
            throw new AuraHandledException('No data received from LWC');
}
        if(String.isBlank(accData.Name)){
            throw new AuraHandledException('Account Name is required');
        }
        insert accData;
    }
}