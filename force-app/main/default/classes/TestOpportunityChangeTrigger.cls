@isTest
public class TestOpportunityChangeTrigger {
    
    @isTest
    static void testCreateAndUpdateOpportunity() {
        
        
        Test.enableChangeDataCapture();
        insert new Opportunity(Name='Sell 100 Widgets',
                               StageName='Prospecting',
                               CloseDate=Date.today().addMonths(3)
                              );
        
        Test.getEventBus().deliver();
        Opportunity[] empRecords = [SELECT  Id,StageName FROM Opportunity];
        Opportunity emp = empRecords[0];
        emp.StageName = 'Closed Won';
        update emp;
        Test.getEventBus().deliver();
        Task[] taskList = [SELECT Id,Subject FROM Task];
        System.assertEquals(1, taskList.size(), 'The change event trigger did not create the expected task.');
    }
    
    
}