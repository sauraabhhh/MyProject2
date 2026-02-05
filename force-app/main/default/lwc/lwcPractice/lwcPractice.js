import { LightningElement,wire,api, track } from 'lwc';
import { createRecord,updateRecord,deleteRecord,getRecord, getFieldValue,notifyRecordUpdateAvailable } from 'lightning/uiRecordApi';
import NAME from '@salesforce/schema/Account.Name';
import PHONE from '@salesforce/schema/Account.Phone';
import CHANNEL from '@salesforce/messageChannel/practiceMessaging__c';
import {publish,subscribe,MessageContext,APPLICATION_SCOPE} from 'lightning/messageService';
import getAccounts from '@salesforce/apex/LwcClass.getAccountsParams';
import Name from '@salesforce/schema/Account.Name';
import update from '@salesforce/apex/LwcClass.updateRecordApex';
import pale from './pale.html';
import vivid from './vivid.html';
import {refreshApex} from '@salesforce/apex';




export default class LwcPractice extends LightningElement {
  /*   @wire(getRecord,{
        recordId:'001dL000015kAgvQAE',
        fields:[NAME,PHONE]
    }) records({error,data}){
            if(data){
                console.log(data);
                console.log(data.fields.Name.value);
            }
            else{
                console.log(error);
            }
        } */

     /*    var recordInput={
            'apiName':'Account',
            'fields':{
                'Name':'Rujuta',
                'Phone':'234567765'
            }
        }
       createRecord(recordInput).then((resolve)=>{
           console.log(resolve);
           console.log('created');
       }).catch((reject)=>{
        console.log(reject);
       }); */

       //this.doUpdate();
       //this.doDelete();


   /*  async doUpdate(){
        console.log('inside');
        let recordInput={
            fields:{
                Id:'001dL00001AotRFQAZ',
                [NAME.fieldApiName]:'Rujuta lot',
                 [PHONE.fieldApiName]:'9028026505'
            }
        };

        try
        {
            let data=await updateRecord(recordInput);
            console.log(data);
        }

        catch(reject){
            console.log(reject);
        }
    }

    async doDelete(){
        let recordId='001dL00001AotRFQAZ';
        
        try{
            console.log('deletingg')
            let data=await deleteRecord(recordId);
            //console.log(data.Id);
            console.log('deleted');
        }
        catch(reject){
            console.log('error');
            console.log(reject);
        }
    }

    send(event){
        let evt=new CustomEvent('sendData',{
            detail:{
                Name:'Rujuta'
            },
            bubbles:true,
            composed:false
        });
        //this.template.querySelector('lightning-button').dispatchEvent(evt);
        console.log('sent')
    }

    constructor(){
        super();
        this.template.addEventListener('sendData',(event)=>{
            console.log('listened inside');
        });
    }

    @wire(MessageContext)context;

    connectedCallback(){
        console.log('hello')
    }

    onSend(event){
        
        let data={
            Name:'Rujuta'
        };
        console.log('sending');
        publish(this.context,CHANNEL,data,{
            scope:APPLICATION_SCOPE
        });
        console.log('send');
        console.log(this.context);
    }

    name={
        'FirstName':'Rujuta',
        'Surname':'Parab'
    };

    saurabh={
        'FirstName':'saurabh',
        'Surname':'Parab'
    }

    perform(event){
        console.log('inside');
        this.name.FirstName=this.saurabh;
    }
    counter=0;
    renderedCallback(){
        console.log(++this.counter);
    } */

   /*  _publicvar;

    @api
    get publicvar() {
        return this._publicvar;
    }

    set publicvar(value) {
        this._publicvar = value;
        console.log('publicvar changed from parent:', value);
    } */

  /*   @api
    publicvar;

    @api
    testvar;

    value;

    
    @track
    name=['saurabh parab'];

    trackName='durva';

    @wire(getAccounts,{id:'$value'}) accts({data,err}){
        if(data){
            this.name.push(data[0].Name);
        }
        else if(err){
            console.log(err);
        }
    }


     @wire(getAccounts,{id:'$testvar'}) acct({data,err}){
        if(data){
            console.log(data?.[0].Name);
            this.trackName=data[0].Name;
        }
        else if(err){
            console.log(err);
        }
    }

    checkLds='';
    @wire(getRecord,{recordId:'$testvar',fields:[Name]}) record({data,err}){
        if(data){
            console.log('saurabh data checking lds');
            console.log(data.fields.Name.value);
            this.checkLds=data.fields.Name.value;
        }

        else if(err){   
            console.log(err);
        }
    }

    click=0;
    async handleLds(event){
        console.log('lds event handling');
        console.log(this.trackName);
        let fields={'Id':this.testvar,'Name':this.trackName+ ++this.click};
        let recordInput={fields};
        let data=await updateRecord(recordInput);

        console.log('lds done');
        console.log(data);
    }

    async handleApex(event){
        console.log('iside apex handle');
        try{
            let data=await update({id:this.testvar});
            console.log(data);
            console.log('parab saurabh');
            console.log('updated');
        }
        catch(err){
            console.log(err);
        }
    }


    
    sendData(event){
        this.value=this.testvar;

        console.log('send data');

        let evt=new CustomEvent('sendEvent',{
            detail:{
                Name:'Rutuja',
                Rollno:'201106065'
            },bubbles:true,composed:true
        });

        this.template.dispatchEvent(evt);

        console.log('send event');


        let evt2=new CustomEvent('sendEvent2',{
            detail:{
                Name:'Durva'
            },bubbles:false,composed:false
        });


        this.template.querySelector('lightning-button').dispatchEvent(evt2);
        console.log('event 2 dispatched');
    }

    rend=0;
    renderedCallback(){
        console.log('render.....');
        console.log('test var changed component rerendered');
        console.log('saurabh parab');
        this.template.querySelector('lightning-button').addEventListener('sendEvent2',(evt)=>{
            console.log('child handler');
            console.log(evt.detail.Name);
        });

        console.log('rendererd callback');
        console.log('parab');
        console.log(this.publicvar);
        console.log('changed gaurav');
        console.log('renderd....');
        console.log('rendered work '+ ++this.rend);
    }

    connectedCallback(){
        console.log('connected callback');
        console.log(this.publicvar);
    } */

    @api
    publicvar;

    recordName;

    @wire(getAccounts,{id:'$publicvar'}) acctRecord(result){
        this.wired=result;
        if(result.data){
            console.log('data');
            console.log(result.data[0].Name);
            //console.log(result.data.fields.Name.value);
            //this.recordName=result.data.fields.Name.value;
            this.recordName=result.data[0].Name;
        }

        else if(result.error){  
            console.log('error');
        }
    }


    async updateRecordEvent(event){
        console.log('update recordd');
        let fields={}; 

        fields['Name']=this.recordName+' up';
        fields['Id']=this.publicvar;

        let recordInput={fields};

        try{
            let update=await updateRecord(recordInput);
            let recordIds=[{
                recordId:this.publicvar
            }];
            let wait=await notifyRecordUpdateAvailable(recordIds);
            console.log(wait);
            console.log('new refresh');
            console.log('updated');
            //refreshApex(this.wired);
        }
        catch(err){
            console.log('error');
            console.log(err);
        }
    }

    name='saurabh';
    boolVal=false;

    check=false;
    checking=false;

    @track items=[{
        'Id':1,
        'Name':'Saurabh'
    },{
        'Id':1,
        'Name':'Sapar'
    }];
    
    constructor(){
        super();
        console.log('child constructor');
        console.log('public var');
        console.log(this.publicvar);
        console.log(this.name);
    }


    connectedCallback(){
        console.log('child connected callaback');
        console.log('publicvar')
        console.log(this.publicvar);
        console.log(this.name);
        this.template.addEventListener('sendData',(event)=>{
            console.log('event ahnadler ins connected');
            console.log(event.detail.Name);
        });

        this.count=0;

    }


    renderedCallback(){
        console.log('count ' +this.count);
        this.count++;
        console.log(this.count);
        console.log(this.publicvar);
        console.log('child renderedered callback');
       /*  this.addEventListener('sendData',(event)=>{
            console.log('event ahnadler ins rendered');
            console.log(event.detail.Name);
        }); */

        //this.template.querySelector('lightning-card').addEventListener('sendData',this.rendereFunction);
    }

    rendereFunction=this.handlerRenderCallbacak.bind(this);

    render(){
        console.log('child render callback');
        return this.boolVal?pale:vivid;
    }
 
    disconnectedCallback(){
        console.log('child disconnected callback');
    }


    errorCallback(error,stack){
        console.log('child error callback');
    }

    onEventFire(event){
        console.log('inside event');
        let evt=new CustomEvent('sendData',{
            detail:{
                Name:'Saurabh'
            },bubbles:true,composed:true
        });

        //this.template.querySelector('lightning-button').dispatchEvent(evt);
        console.log('fired');
    }

    handlerRenderCallbacak(event){
        console.log('event handler is rendered');
        console.log(event.detail.Name);
        console.log('Name: '+this.name);
    }

    clickSame(event){
        console.log('mac');

        this.items.forEach((item)=>{
            console.log(item.Name);
            if(item.Id==1){
                item.Name='Parab';
            }
        })
    }
}