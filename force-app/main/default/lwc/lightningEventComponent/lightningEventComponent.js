import { LightningElement,wire } from 'lwc';
import Case from '@salesforce/schema/Case';
import Status from '@salesforce/schema/Case.Status';
import { getObjectInfo, getPicklistValues, getPicklistValuesByRecordType } from 'lightning/uiObjectInfoApi';

export default class LightningEventComponent extends LightningElement {
    recordTypeId;
    @wire(getObjectInfo,{objectApiName:Case}) caseInfo({data,error}){
        if(data){
            console.log('saurabh');
            console.log(data);
            this.recordTypeId=data.defaultRecordTypeId;
        }

        else{
            console.log(error);
        }
    } 

    @wire(getPicklistValues,{
        recordTypeId:'$recordTypeId',
        fieldApiName:Status
    }) picklistValue({data,err}){
        if(data){
            console.log('inside data');
            console.log(data.values);
        }
        else{
            console.log('inside error');
            console.log(err);
        }
    }

    showData(event){
        console.log(this.caseInfo.data.defaultRecordTypeId);
        console.log(this.picklistValue?.data);
    }

}