public class Accounts extends fflib_SObjectDomain{
    public Accounts(List<Account>sObjectList) {
       super(sObjectList);
    }


    public class Constructor implements fflib_SObjectDomain.IConstructable {
        
        public fflib_SObjectDomain construct(List<SObject>sObjectList) {
            return new Accounts(sObjectList);
        }
    }
    
    public override void onApplyDefaults() {
        System.debug('IN ON apply');
        for (Account acct:(List<Account>)Records) {
            acct.Description = 'Domain classes rock!';
        }
        System.debug('Records '+Records);
    }
        
    public override void onBeforeUpdate(Map<Id, sObject>existingRecords) {
        System.debug('On Before Update');
        System.debug('existingRecords In Ac '+existingRecords);
        String rock = 'Domain classes rock!';
        List<Account> updatedAccounts = new List<Account>();
        for (Account acct:(List<Account>) Records) {
            System.debug('rock.getLevenshteinDistance(acct.Description)'+acct.Description);
            acct.Description = 'rock';
            //acct.AnnualRevenue = rock.getLevenshteinDistance(acct.Description);
            updatedAccounts.add(acct);
        }
        System.debug('updatedAccounts '+updatedAccounts);
        
        fflib_SObjectUnitOfWork uow = new fflib_SObjectUnitOfWork(new Schema.SObjectType[] {Account.SObjectType});
        uow.registerDirty(updatedAccounts);
    }    
    
}