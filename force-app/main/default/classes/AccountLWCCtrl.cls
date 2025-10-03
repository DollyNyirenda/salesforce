public with sharing class AccountLWCCtrl {
    
    @AuraEnabled
    public static List<Account> search(String condition){
    	if(String.isNotBlank(condition)){
    		condition = '%'+condition+'%';
    		return [SELECT Id,Name,Phone
	        			FROM Account 
	        			WHERE Name LIKE :condition
                        ORDER BY Name ASC];
    	} else {
            return [SELECT Id,Name,Phone 
	        			FROM Account ORDER BY Name ASC];
        }
    }

    @AuraEnabled
    public static void save(Account objectAccount){
        upsert objectAccount;
    }

    @AuraEnabled
    public static void deleteRecord(Account objectAccount){
    	delete objectAccount;
    }

}