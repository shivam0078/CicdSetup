public with sharing class AccountDomain extends fflib_SObjectDomain {
    
    public AccountDomain(List<Account> records) {
        super(records);
    }
    public class Constructor implements fflib_SObjectDomain.IConstructable {
        
        public fflib_SObjectDomain construct(List<SObject>sObjectList) {
            return new AccountDomain(sObjectList);
        }
    }
    // Before Insert logic
    public override void onBeforeInsert() {
        for (Account acc : (List<Account>) Records) {
            if (String.isBlank(acc.Industry)) {
                acc.Industry = 'Technology'; // default value
            }
            if (acc.Name != null && acc.Name.containsIgnoreCase('test')) {
                acc.addError('Account name cannot contain "test".');
            }
        }
    }
    
    // Before Update logic
    public override void onBeforeUpdate(Map<Id, SObject> existingRecords) {
        System.debug('Records===> '+Records);
        System.debug('Records===> '+existingRecords);
        for (Account acc : (List<Account>) Records) {
            Account oldAcc = (Account) existingRecords.get(acc.Id);
            
            // Business rule: Industry cannot be changed once set
            if (oldAcc.Industry != null && acc.Industry != oldAcc.Industry) {
                acc.addError('Industry cannot be modified after creation.');
            }
        }
    }
    
    // After Insert logic
    public override void onAfterInsert() {
        List<Contact> contactsToCreate = new List<Contact>();
        for (Account acc : (List<Account>) Records) {
            contactsToCreate.add(new Contact(
                LastName = acc.Name + ' Contact',
                AccountId = acc.Id
            ));
        }
        if (!contactsToCreate.isEmpty()) {
            insert contactsToCreate;
        }
    }
}