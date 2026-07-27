public class Account_Selector extends fflib_SObjectSelector{
//This constructor is COMPLETELY OPTIONAL!! YOU DO NOT NEED IT! But I wanted to show the default parameters you can change
        //via the constructor if you want to change them.
	public Account_Selector(){
                /*This is calling the fflib_SObjectSelector classes constructor and setting the following booleans:
                  1) If the selector queries should use field sets
                  2) If you would like to enforce CRUD security
                  3) If you would like to enforce FLS
                  4) If you would like to sort selected fieldss
                */
		super(false, true, true, false);
	}

       //Add the base fields for the object that should just be used in absolutely every query done by this class
	public List<Schema.SObjectField> getSObjectFieldList(){
		return new List<Schema.SObjectField>{
				Account.Id,
				Account.Name,
                Account.Phone    
		};
	}

        //Allows you to easily get the object type for the object being queried by this class
	public Schema.SObjectType getSObjectType(){
		return Account.SObjectType;
	}

        //Allows you to create a query that selects records by a set of ids (basically adds the WHERE Id IN :ContactIds to the query)
	public List<Account> selectById(Set<Id> accountIds){
		return (List<Account>) selectSObjectsById(accountIds);
	}
    // sample code
    public List<Account> selectByCondition(String name){
        String query = newQueryFactory().selectField('Owner.Name').setCondition('Name = :name').setLimit(1).
        				toSOQL();
        System.debug('query '+query);
        return (List<Account>) Database.query(query);

    }
    
    public List<Account> selectAccWithCase(){
         /*String query = newQueryFactory().selectField('Owner.Name').setCondition('createddate = This_Month').setLimit(1).
        				toSOQL();*/
        String csId = '0015i00000W5MKvAAN';
        String name = 'Mohawk Solutions';
        fflib_QueryFactory accQueryFactory  = newQueryFactory().selectField('Owner.Name').selectField('Rating').setCondition('Name = :name').setLimit(1);
        fflib_QueryFactory caseQueryFactory = new Case_Selector().addQueryFactorySubselect(accQueryFactory).setCondition('Status = \'new\' AND Custom_Account__c = :csId'); 
        String query = accQueryFactory.toSOQL();
        System.debug('query '+query);
        List<Account> lst = new List<Account>((List<Account>) Database.query(query));
        System.debug('lst '+lst);
        for(Account ac : lst){
             
            for(case obj : ac.Cases){
              
                System.debug('obj '+obj.SUbject);
            }
        }
        return (List<Account>) Database.query(query);
        
    }
}