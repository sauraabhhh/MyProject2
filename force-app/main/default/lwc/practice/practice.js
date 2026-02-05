import { LightningElement,api,wire } from 'lwc';
/* import {getRecord,updateRecord,createRecord,deleteRecord} from 'lightning/uiRecordApi';
import Phone from '@salesforce/schema/Contact.Phone';
import Name  from '@salesforce/schema/Contact.LastName';
import lastModified from '@salesforce/schema/Contact.LastModifiedDate';
import Contact from '@salesforce/schema/Contact';
import getContact from '@salesforce/apex/practice.getContact';
import getcontactList from '@salesforce/apex/practice.getcontactList'; */
import { createRecord,updateRecord,deleteRecord,getRecord } from 'lightning/uiRecordApi';
import Account from '@salesforce/schema/Account';
import name from '@salesforce/schema/Account.Name';
//import getAccounts from '@salesforce/apex/LwcClass.getAccounts';

import CHANNEL from '@salesforce/messageChannel/newChannelMessage__c';
import { MessageContext,createMessageContext,releaseMessageContext,subscribe,publish } from 'lightning/messageService';
import {refreshApex} from '@salesforce/apex';
import getAccountsParams from '@salesforce/apex/LwcClass.getAccountsParams';
import updateAccountRecord from '@salesforce/apex/LwcClass.updateRecordApex';

//const fields=[Name,Phone,lastModified];
export default class Practice extends LightningElement {

    dataValue='Parab';

    constructor(){
        super();
        console.log('parent constructor');
    }

    recordId='001dL00000NjxECQAZ';

    accountName='durva';

    @wire(getAccountsParams, { id: '$recordId' })accounts(result) {
        this.wiredResult = result;
        const { data, error } = result;

        if (data) {
            console.log('hello wire');
            this.accountName = data[0].Name;
        } else if (error) {
            console.log(error);
        }
    }

    async updateAccountRecord(event){
        try{
            //let updateData=await updateAccountRecord({id:this.recordId})
            //console.log(updateData);
            console.log('inside refresh');
            refreshApex(this.wiredResult);

            console.log('refresh');
            //console.log(refresh);
        }

        catch(err){
            console.log('error in refresh');
            console.log(err);
        }
    }

    connectedCallback(){
        console.log('parent connected');
    }


    disconnectedCallback(){
        console.log('parent disconnected');
    }


    renderedCallback(){
        console.log('parent rendered callback');
    }

   /*  render(){
        console.log('parent render');
    } */


    errorCallback(error,stack){
        console.log('error');
        console.log(error);
        console.log(stack);
        console.log('exit');
    }



    recordValue;
    
    insertRecordId(event){
        this.recordValue=event.target.value;
    }
/* 
    @wire(MessageContext) mc;

    publichContext(evt){
        console.log('publishing message context');
        publish(this.mc,CHANNEL,{MothersName:'Samruddhi'});        
    }
    
    varTest;

    handleVarTest(event){
        console.log('button clicked');
        console.log(this.varTest);
    }

    enterTestData(event){
        this.varTest=event.target.value;
    }

    sharingParentData='';

    actualRecordId='001dL00001qJ1zgQAC';

    @wire(getRecord,{recordId:'$actualRecordId',fields:[name]}) record({data,error}){
    if(data){
            console.log(data.fields.Name.value);
            this.displayName=data.fields.Name.value;
        }
    else if(error){
            console.log('error');
        }
   }


   @wire(getAccounts,{}) accts;

    displayName;
    acctName;
    recordId;

    onAccountName(event){
        this.acctName=event.target.value;
        console.log(this.acctName);
    }

    onUpdateAccountName(event){
        this.acctName=event.target.value;
    }

    async updateAccount(){
        console.log('inside update');
        let fields={};
        fields['Name']=this.acctName;
        fields['Id']=this.actualRecordId;
        console.log('out fields')

        try{
            console.log('inside try');
            let recordInput={fields};
            const update=updateRecord(recordInput);
            console.log(update);
            console.log('success');
        }

        catch(err){ 
            console.log('error in update');
        }

    }
    
    async saveAccount(){
        console.log(this.acctName);
        let fields={};
        fields['Name']=this.acctName;
        console.log('name '+fields.Name);
        console.log(fields);

        let recordInput={apiName:Account.objectApiName,fields};
        console.log(Account.objectApiName);
        console.log('hie');

        try{
            const resp=await createRecord(recordInput);
            console.log('bye');
            console.log(resp.id);
            this.recordId=resp.id;
        }

        catch(err){
            console.log('error');
        }
    }

    async deleteAccount(){
        try{
            let deleteRecordid=this.recordId;
            const deleAcc=await deleteRecord(deleteRecordid);
            console.log('complete delete');
        }

        catch(err){
            console.log('Delete Error');
        }
    }


    connectedCallback(){
        console.log('hello connected');
        this.methodGetAccounts();
        this.template.addEventListener('sendEvent',(event)=>{
            console.log('event handled');
            console.log(event.detail.Rollno);
            console.log(event.detail.Name);
        });
        this.template.addEventListener('sendEvent2',(event)=>{
            console.log('welcome');
            console.log(event.detail.Name);
        });

        this.template.addEventListener('parent',(evt)=>{
            console.log('inside parent data send event');
            let data=evt.detail.Parent;
            this.sharingParentData=data;
        });

        
    }

    renderedCallback(){
        console.log('hello rendered callback');
        // this.template.addEventListener('parent',(evt)=>{
            //console.log('inside parent data send event');
            //let data=evt.detail.Parent;
          //  this.sharingParentData=data;
        //}); 

        console.log(this.accts);
        console.log('mahesh');

        let v=this.accts?.data?.[0].Name || 'Mahesh gunda';
        console.log(v);
        
    }

    async methodGetAccounts(){
        const accts=await getAccounts();
        this.data=[{
            Name:'Saurabh',
            Id:'28gbws'
        },{
            Name:'Parab',
            Id:'30yrsbh'
        }];

        console.log('hello');

        this.testData=[];
        for(let i=0;i<accts.length;i++){
            let item={
                Name:accts[i].Name,
                Id:accts[i].Id
            };

            this.testData.push(item);
        }

        console.log(this.testData);
        console.log(accts);

        this.boll=false;

    }

    columns=[
        {label:'Name',fieldName:'Name'},
        {label:'Id',fieldName:'Id'}
    ];

    boll=false;

    parentButton(event){
        console.log('change in data');
        this.sharingParentData='Saurabh Parab';
        console.log(this.sharingParentData);
        console.log('data changed');
        console.log(this.accts.data[0].Name);
        console.log('mdhruvikahesh');

        let v=this.accts.data[0]?.Name || 'Lost and found';
        console.log(v);
    } */

/*     @api
    recordId;
    load;
    name;
    lastModifiedSince;
    createName;

    @wire (getRecord,{recordId:'$recordId',fields:fields}) record({data,err}){
        if(data){
            console.log(data);
            console.log('Name = '+data.fields.LastName.value);
            this.load=data.fields.LastName.value;
            this.lastModifiedSince=data.fields.LastModifiedDate.value;
        }
    }


    onEnter(event){
        this.name=event.target.value;
    }

    update(event){
        console.log('hie');
        console.log(this.name);
        let recordInput={
            "fields":{
                "Id":this.recordId,
                "LastName":this.name
            }
        };

        const clientOption={
            'ifUnmodifiedSince':this.lastModifiedSince
        };

        console.log(recordInput);
        console.log('hello');

        updateRecord(recordInput).then((resolve)=>{
            console.log(resolve);
            console.log('saved');
        }).catch((reject)=>{
            console.log(reject);
            console.log('error');
        });
    }

    onCreate(event){
        this.createName=event.target.value;
    }

    create(event){
        let recordInput={
            'apiName':'Contact',
            'fields':{
                'LastName':this.createName
            }
        }
        createRecord(recordInput).then((resolve)=>{
            console.log('created');
            console.log(resolve);
        }).catch((reject)=>{
            console.log('error');
            console.log(reject);
        });
    }

    ondelete(event){
        let recordId="003dL00000bNZz4QAG";
        deleteRecord(recordId).then((resolve)=>{
            console.log(resolve);
            console.log('deleted');            
        }).catch((reject)=>{
            console.log(reject);
            console.log('error');
        });
    }

    returnContact(){
        let parameters={
            "Name":"jadeja",
            "Email":"a"
        };
        getContact(parameters).then((resolve)=>{
            console.log(resolve);
       }).catch((reject)=>{
            console.log(reject);
            console.log('error');
       });
    }

    @wire(getcontactList,{"Name":"jadeja"})
    contactRecord({data,error}){
        if(data){
            console.log('found');
            console.log(data);
        }
    } */

}