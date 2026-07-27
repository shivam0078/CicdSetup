public class ListViewButtonDemo {
    public List<Opportunity> opportunities{get;private set;}
    public ListViewButtonDemo(ApexPages.StandardSetController stdSetController){
        opportunities = (List<Opportunity>) stdSetController.getSelected();
        System.debug('opportunities '+opportunities);
    }
}