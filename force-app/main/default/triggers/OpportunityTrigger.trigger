trigger OpportunityTrigger on Opportunity (After update) {
    
    Set<Id> setOfAccountId = new Set<Id>();
    for(Opportunity oppObj : Trigger.New){
        
        if(oppObj.AccountId != null){
            setOfAccountId.add(oppObj.AccountId);
        }
        
    }
    if(setOfAccountId.size() > 0){
        //Map<Id,Account> mapOfAccount = [SELECT Id, AnnualRevenue From Account Where Id In : setOfAccountId];
        AggregateResult[] ar = [SELECT SUM(Amount) sumOfAmount, AccountId From Opportunity where 
                                AccountId In : setOfAccountId group By AccountId];
        
        List<Account> updateAccountList = new List<Account>();
        For(AggregateResult accId : ar){
            Account objac = new Account(); 
            objac.id=  (string) accId.get('AccountId');
            objac.AnnualRevenue = (decimal) accId.get('sumOfAmount');
            updateAccountList.add(objac);
        }
        if(updateAccountList.size() > 0){
            update updateAccountList;
        }
    }
}