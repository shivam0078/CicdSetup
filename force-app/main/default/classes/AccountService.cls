public with sharing class AccountService {   
    public static void getIndividualAccount() {
        Account objacc =  new AccountSelector().selectIndividualAccounts('0015i00000Os5vzAAB');
        System.debug('Individual Account==> '+objacc);
    }
    public static void getTop5RecentAccounts() {
        List<Account> accountList = new AccountSelector().selectRecentAccounts(1);
        System.debug('Limit Set Example==> '+accountList);
    }
    public static void getAccountsWithOpps() {
        Set<Id>accIds = new Set<Id>{'0015i00000Os5vzAAB','0015i00000W5MKbAAN','0015i00000W5MKrAAN','0015i00000W5MKaAAN'};
            List<Account> accountWithOpp = new AccountSelector().selectWithOpportunities(accIds);
        System.debug('Parent To Child Example ==> '+accountWithOpp);
        for (Account acc : accountWithOpp) {
            System.debug('Account: ' + acc.Name + ' (' + acc.Id + ')');
            if (acc.Opportunities != null && !acc.Opportunities.isEmpty()) {
                System.debug('Opportunity Size ' + acc.Name + ' (' + acc.Opportunities.Size() + ')');
                for (Opportunity opp : acc.Opportunities) {
                    System.debug(' Opp: ' + opp.Name +
                                 ', Stage=' + opp.StageName +
                                 ', Amount=' + opp.Amount);
                }
            } else {
                System.debug('No Opportunities for this Account');
            }
        }
        
    }
    public static void selectWithParentAccount() {
        Set<Id>accIds = new Set<Id>{'0015i00000W5MKrAAN'};
            List<Account> parentRecords = new AccountSelector().selectWithParentAccount(accIds);
        System.debug('Child To Parent Example==> '+parentRecords);
 }
    
    public static void updateRating() {
        /*fflib_SObjectUnitOfWork uow = new fflib_SObjectUnitOfWork(
            new List<Schema.SObjectType>{ Account.sObjectType}
        );*/
        Set<Id>accIds = new Set<Id>{'0015i00000Os5vzAAB','0015i00000W5MKbAAN','0015i00000W5MKrAAN','0015i00000W5MKaAAN'};
            List<Account> accountWithOpp = new AccountSelector().selectWithOpportunities(accIds);
        for (Account acc : accountWithOpp) {
            System.debug('Account: ' + acc.Name + ' (' + acc.Id + ')');
            if (acc.Opportunities != null && !acc.Opportunities.isEmpty()) {
                acc.Rating = acc.Opportunities.size() > 5 ? 'Hot' : 'Cold';
                //uow.registerDirty(acc);
            }
        }
         //uow.commitWork();
    }
}