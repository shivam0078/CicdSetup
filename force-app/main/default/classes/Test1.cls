public class Test1 {
   // Set up the unit of work
   fflib_ISObjectUnitOfWork uow = new fflib_SObjectUnitOfWork(
      new List<Schema.SObjectType>{
         Account.sObjectType,
         Contact.sObjectType,
         Case.sObjectType
      }
   );
 
  
   Account ac = new Account(Name = 'Quirky Apex');
  
 
 
}