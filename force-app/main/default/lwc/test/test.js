import { LightningElement,api,track } from 'lwc';
export default class Test extends LightningElement {
@api RecordId;
@track id;
connectedCallback() {
    console.log('this '+this.RecordId);
    this.id = this.RecordId;
}

}