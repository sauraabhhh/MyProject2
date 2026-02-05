import { LightningElement,api, wire } from 'lwc';
import { getRecord,getFieldValue,createRecord,notifyRecordUpdateAvailable } from 'lightning/uiRecordApi';
import contName from '@salesforce/schema/Contact.Name';
import getTheContact from '@salesforce/apex/RefreshClass.getTheContact';
import {registerRefreshHandler} from 'lightning/refresh';



export default class LwcComponent extends LightningElement {
   /*  @api
    contact;

    @api
    contactid; */
 /*    @wire(getRecord,{recordId:"$recordId",fields:[contName]}) record({data,err}){
        if(data){
            this.recordName=data.fields.Name.value;
        }
    } */

 /*    @wire(getRecord,{recordId:'$contact',fields:[contName]}) record; */

    /* getDetails(event){
        console.log(this.contactid);
        event.preventDefault();
        let evt=new CustomEvent('contactselected',{
            detail:{
                id:this.contactid
            }
        });
        this.dispatchEvent(evt)
    }

    get recordName(){
        return getFieldValue(this.record.data,contName);
    } */

    click(event){
      /*   getTheContact({Id:this.recordId,name:this.name}).then((result)=>{
            console.log('updated');
            //notifyRecordUpdateAvailable([{recordId:this.recordId}]);
        }).catch(()=>{
            console.log('failed');
        }) */
    }

   /*  @api
    recordId; */

    name;

    enterVal(event){
        this.name=event.target.value;
    }

    @api name;

    connectedCallback(){
        registerRefreshHandler(this,()=>{
            return new Promise((resolve,reject)=>{
                console.log('3');
                console.log('component handler');
                alert('component handeled');
                resolve(true);
            });
        });
    }
}