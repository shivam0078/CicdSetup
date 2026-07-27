public class AccountSelector extends fflib_SObjectSelector { 
    
    public Schema.SObjectType getSObjectType() {
        return Account.sObjectType;
    }
    public override String getOrderBy() {
        return 'CreatedDate DESC';
    }
    public List<Schema.SObjectField> getSObjectFieldList() {
        return new List<Schema.SObjectField> {
            Account.ID,
                Account.Description,
                Account.Name,
                Account.AnnualRevenue,
                Account.CreatedDate
                };
                    }
    
    
    /*public List<Account> selectById(Set<ID> idSet) {
        return (List<Account>) selectSObjectsById(idSet);
    }*/
    //Select records on basis of accountId
    public Account selectIndividualAccounts(Id accountId) {
        return Database.query(
            newQueryFactory()
            .setCondition('Id = : accountId')
            .toSOQL()
        );
    } 
    // Parent To Child Query
    public List<Account> selectWithOpportunities(Set<Id> accountIds) {
        fflib_QueryFactory qf = newQueryFactory();
        qf.setCondition('Id IN : accountIds');
        qf.subselectQuery('Opportunities').selectFields(new List<String>{ 'Id', 'Name', 'StageName', 'Amount' });
        return Database.query(qf.toSOQL());
    }
    
    // Child To Parent Query
    public List<Account> selectWithParentAccount(Set<Id> accountIds) {
        fflib_QueryFactory qf = newQueryFactory();
        qf.setCondition('Id IN :accountIds');
        qf.selectField('Parent.Name');
        qf.selectField('Parent.Industry');
        qf.selectField('Phone');
        return Database.query(qf.toSOQL());
    }
    
    //Selecct accountRecord based on limit.
    public List<Account> selectRecentAccounts(Integer limitSize) {
        fflib_QueryFactory qf = newQueryFactory();
        //qf.addOrdering('CreatedDate', fflib_QueryFactory.SortOrder.DESCENDING);
        qf.setLimit(limitSize);
        System.debug('qf '+qf.toSOQL());
        return Database.query(qf.toSOQL());
    }
}