public class BankAccountController {
    public static void createAccount(String accNum,String name,Decimal initial,String type){
        Bank_Account__c newAcc=new Bank_Account__c();
        newAcc.Name=accNum;
        newAcc.Balance__c=initial;
        newAcc.Customer_Name__c=name;
        newAcc.Account_Type__c=type;
        insert newAcc;
        System.debug('Account created for ' + name + ' with Balance: ' + initial);
    }
    public static void deposit(String accNum,Decimal amt){
        Bank_Account__c acc= [SELECT Id,Balance__c from Bank_Account__c where name=:accNum limit 1];
        acc.Balance__c+=amt;
        update acc;
        System.debug('Deposit Successful! New Balance: ' + acc.Balance__c);
    }
    public static void withdraw(String accnum,Decimal amt){
        Bank_Account__c acc=[SELECT Id,Balance__c from Bank_Account__c where name=:accnum limit 1];
        if(acc.Balance__c>=amt){
            acc.Balance__c-=amt;
            update acc;
            System.debug('Withdrawal Successful! Remaining: ' + acc.Balance__c);
        }else{
            System.debug('Insufficient Funds!');
        }
    }
    
   public static void showAcc(){
    
    List<Bank_Account__c> acc = [
        SELECT Name,
               Customer_Name__c,
               Balance__c,
               Account_Type__c
        FROM Bank_Account__c
    ];
    
    System.debug('===== Bank Accounts =====');
    
    for(Bank_Account__c a : acc){
        
        System.debug(
            'Acc No: ' + a.Name +
            ' | Owner: ' + a.Customer_Name__c +
            ' | Type: ' + a.Account_Type__c +
            ' | Balance: ' + a.Balance__c
        );
    }
}
}