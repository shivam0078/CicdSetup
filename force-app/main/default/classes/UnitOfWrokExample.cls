public class UnitOfWrokExample{
    
    public void createAccountsWithOpps() {
        fflib_SObjectUnitOfWork uow = new fflib_SObjectUnitOfWork(
            new List<Schema.SObjectType>{ Account.sObjectType, Opportunity.sObjectType }
        );
        
        Account acc = new Account(Name = 'Tech Corp FFLIB');
        uow.registerNew(acc);
        
        Opportunity opp1 = new Opportunity(
            Name = 'Big Deal FFLIB',
            StageName = 'Prospecting',
            CloseDate = Date.today().addMonths(1),
            Amount = 50000
        );
        uow.registerNew(opp1, Opportunity.AccountId, acc);
        
        Opportunity opp2 = new Opportunity(
            Name = 'Renewal Deal',
            StageName = 'Qualification',
            CloseDate = Date.today().addMonths(2),
            Amount = 120000
        );
        uow.registerNew(opp2, Opportunity.AccountId, acc);
        
        uow.commitWork();
    }
     public void updateAccounts() {
        List<Account> accountList = new AccountSelector().selectRecentAccounts(1);      
        fflib_SObjectUnitOfWork uow = new fflib_SObjectUnitOfWork(
            new List<Schema.SObjectType>{ Account.sObjectType, Opportunity.sObjectType }
        );
        for (Account acc : accountList) {
            System.debug('acc..'+acc.Id);
            acc.Name = 'Update '+System.now();
            uow.registerDirty(acc);
        }
        uow.commitWork();
    } 
    
    public void deleteAccounts() {
        List<Account> accountList = new AccountSelector().selectRecentAccounts(1);      
        fflib_SObjectUnitOfWork uow = new fflib_SObjectUnitOfWork(
            new List<Schema.SObjectType>{ Account.sObjectType, Opportunity.sObjectType }
        );
        for (Account acc : accountList) {
            uow.registerDeleted(acc);
        }
        uow.commitWork();
    } 
    
    
}