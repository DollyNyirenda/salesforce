public with sharing class SOQL {
    public SOQL() {
        List<Account> LstAccount = [Select Id, Name, Phone, Website, Industry From Account where Rating = 'Hot' limit 10];
        System.debug('ListAccount' + LstAccount);  
        for (Account acc : LstAccount) {
            System.debug('acc' + acc.Rating);
        }
        System.debug('ListAccount' + LstAccount);

    }
}