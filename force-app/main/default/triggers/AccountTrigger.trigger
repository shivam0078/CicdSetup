trigger AccountTrigger on Account (before insert,after insert,before update , after update) 
{
    System.debug('In domain');
     fflib_SObjectDomain.triggerHandler(AccountDomain.Class);
    /*if (Trigger.isBefore && Trigger.isInsert) {
        AccountTriggerHandler.CreateAccounts(Trigger.new);
    }*/	
}