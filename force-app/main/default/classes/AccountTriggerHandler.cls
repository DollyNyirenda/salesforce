public with sharing class AccountTriggerHandler {
    public static void beforeInsert(List<Account> newAccounts) {
        for(Account newAccount : newAccounts){
            newAccount.Name = newAccount.Type + ' - ' + newAccount.Name;
        }
    }
        public static void afterInsert(List<Account> newAccounts){
            List<Contact> lstContact = new List<Contact>();
        for(Account newAccount : newAccounts){
            Contact ct = new Contact();
            ct.LastName = 'Default:' + newAccount.Name;
            ct.AccountId = newAccount.Id;
            lstContact.add(ct);
        }
            insert lstContact;
        }

    }
