public with sharing class AccCtrl {
    
    public List<Account> accounts {get;set;} 
	public String searchCondition {get;set;}
	public Account currentRecord {get;set;}

    public void searchAccount(){
    	if(String.isNotBlank(searchCondition)){
    		String likeCondition = '%'+searchCondition+'%';
    		accounts = [SELECT Id,Name,Owner.Name 
	        			FROM Account 
	        			WHERE Name LIKE :likeCondition];
    	} else {
            accounts = [SELECT Id,Name,Owner.Name 
	        			FROM Account];
        }
    }

    public void deleteRecord(){
    	String index = Apexpages.currentPage().getParameters().get('index');
    	System.debug('==recordIndex==' + index);
    	delete accounts[Integer.valueOf(index)];
    	accounts.remove(Integer.valueOf(index));
    }

    public void initRecordById(){
    	String recordId = Apexpages.currentPage().getParameters().get('id');
    	System.debug('==recordId==' + recordId);
    	if(String.isBlank(recordId)){
    		currentRecord = new Account();
    	} else {
    		currentRecord = [SELECT Id, Name FROM Account WHERE Id = :recordId];
    	}
    }

    public void savRecord(){
    	upsert currentRecord;
    }

}