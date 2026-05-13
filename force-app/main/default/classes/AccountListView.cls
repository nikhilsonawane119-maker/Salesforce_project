public with sharing class AccountListView {
    
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts(String searchKey) {
        
        String key = '%' + searchKey + '%';
        
        return [
            SELECT Id, Name, Industry, Phone, Type, AnnualRevenue
            FROM Account
            WHERE Name LIKE :key
            ORDER BY CreatedDate DESC
            LIMIT 50
        ];
    }
}