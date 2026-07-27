public class QueablePOC implements Queueable {
private List<Account> msbrRecordList;
    private Account msbrRecord;
    private Integer batchSize = 200;
    private Integer executionCount = 0;
    Integer totalRecords =0;
    private Integer previousIndexing=0;
    
    // Constructor to accept MSBR record IDs
    public QueablePOC(List<Account> msbrRecordList, Integer executionCount) {
        System.debug('executionCount cons '+executionCount);
        this.msbrRecordList = msbrRecordList;
        this.previousIndexing = previousIndexing;
        this.executionCount = executionCount;
        totalRecords =  msbrRecordList.size();
        If(msbrRecordList.size() > 0){
            this.msbrRecord = msbrRecordList[executionCount];
        }   
    }
     public void execute(QueueableContext context) {
        System.debug('MSBRID==>'+msbrRecord);
        System.debug('totalRecords '+totalRecords);
        executionCount = increaseExecution(executionCount);
         previousIndexing = executionCount;
         System.debug('executionCount '+executionCount);
           System.debug('previousIndexing '+previousIndexing);
                System.debug('totalRecords '+totalRecords);
        if(executionCount < totalRecords){
             System.enqueueJob(new QueablePOC(msbrRecordList,executionCount));
        } 
    }
    public static Integer increaseExecution(integer executionCount){
        
        System.debug('In method '+executionCount);
        return executionCount + 1;
    }
}