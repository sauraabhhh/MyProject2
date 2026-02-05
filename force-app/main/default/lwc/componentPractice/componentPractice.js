/* import { LightningElement,wire } from 'lwc';
import {createRecord, getRecord,updateRecord,deleteRecord} from 'lightning/uiRecordApi';
import Phone from '@salesforce/schema/Contact.Phone';
import SystemModstamp from '@salesforce/schema/Account.SystemModstamp';
import Channel from '@salesforce/messageChannel/Communication__c';
import { MessageContext,publish,createMessageContext,releaseMessageContext,APPLICATION_SCOPE } from 'lightning/messageService'; */
import {LightningElement,wire,track} from 'lwc'
import {createRecord,deleteRecord,updateRecord,getRecord} from 'lightning/uiRecordApi';
import book from '@salesforce/schema/book__c';
import name from '@salesforce/schema/book__c.book_name__c';
import id from '@salesforce/schema/book__c.Id';
import channel from '@salesforce/messageChannel/newSaurabhChannel__c';
import {publish,subscribe,unsubscribe,MessageContext,createMessageContext,releaseMessageContext} from 'lightning/messageService';

export default class ComponentPractice extends LightningElement {

    handleChange(event){
        console.log('listen');
        console.log(event.target);
        console.log(event.target.surname);
    }

    //@wire(MessageContext) mc;
    constructor(){
        super();
        this.mc=createMessageContext();
    }

    renderedCallback(){
        this.sub=subscribe(this.mc,channel,(message)=>{
            console.log('subscribed');
            console.log(message.CustomerName);
            console.log(message.CustomerId);
        });

        console.log(this.sub);
    }

    cancelEvent(event){
        unsubscribe(this.sub);
    }
    /* name;
    age;
    childName='saurabh';
    show=true;

    constructor(){
        super();
        console.log(this);
        console.log('inside constrcutor parent');
        console.log('outside constructor parent');
    }

    errorCallback(error,stack){
        console.log('inside parent error');
        console.log(error);
        console.log(stack);
        console.log('outside parent error');
    }


    connectedCallback(){
        console.log('inside connected callback parent');

        this.template.querySelector()       

        this.template.addEventListener('send',(event)=>{
            console.log('handling teh event');
            console.log(event.detail);

            this.name=event.detail.name;
            this.age=event.detail.age;

            console.log(this.name+' '+this.age);
        });

        this.template.addEventListener('childEvents',(event)=>{
            console.log('okay');
            //this.show=false;
        })    

        console.log('outside connect callback parent');
    }

    renderedCallback(){
        console.log('inside rendered callback parent');
        console.log('outside rendered callback parent');
    }



    childName='saurabh';
    @track booked;

    @wire(getRecord,{recordId:'a01dL00001hxjkdQAA',fields:[name]}) record({data,err}){
        if(data){       
            console.log(data.fields.book_name__c.value);
            this.booked=data.fields.book_name__c.value
        }
        else{
            console.log('error');
        }
    }

    onCreate(event){
        console.log('on submit');
        let data=this.bookName;

        console.log(data);

        this.createData(data);
    }

    onEdit(event){
        console.log('edit');

        this.editData(this.bookName);
    }

    
    onDelete(event){
        console.log('delete');
        this.deleteData(this.bookName);
    }

    bookName;

    onValueChange(event){
        console.log(event.target.value);
        this.bookName=event.target.value;
    }


    async createData(data){
        console.log('inside create')
        let fields={};
        fields[name.fieldApiName]=data;
        let recordInput={
            apiName:book.objectApiName,
            fields
        };

        console.log('making a request');

        try{
            const resolve=await createRecord(recordInput);
        }
        catch(error){
            console.log('eror creating')
       }
    }


    async editData(data){

        let fields={};
        fields[name.fieldApiName]=data;
        console.log(id.fieldApiName);
        fields[id.fieldApiName]='a01dL00001hxjkdQAA';
        let recordInput={
            fields
        };

        try{
            const resolved=await updateRecord(recordInput);
            console.log('success');
            console.log(resolved);
        }

        catch(err){
            console.log(err);
            console.log('error');
        }

    }

    async deleteData(data){
        console.log(data);

        try{
            const resolved=await deleteRecord(data);
            console.log('sucesss');
        }

        catch(err)
        {
            console.log('error');
            console.log(err);
        }

    }

    handleChange(event){
        console.log('inside handler');
        console.log(event.target);
        console.log(event.target.surname);
    }
 */



























   /*  lastName;
    recordId; */

/*     @wire(getRecord,{recordId:'003dL00001KtwqtQAB',fields:[Phone]}) record({data,error}){
        if(data){
            console.log(data.fields.Phone.value);
        }

        else{
            console.log(error);
        }

        console.log('printing');
        console.log(data);
        console.log(error);
    } */

 /*    enterLastName(event){
        console.log(event.target.value);
        this.lastName=event.target.value;
    }

    async saveRecord(event){
        console.log('about to save');
        console.log(this.lastName);
        var recordInput={
            apiName:'Contact',
            fields:{
                LastName:this.lastName,
                Phone:'90280265065'
                }
            }

        var response=await createRecord(recordInput);
        this.recordId=response.id;
        console.log(response.id);
    }

    async onUpdateRecord(event){
        let recordInput={
            fields:{
                Id:'003dL00001KufCXQAZ',
                Phone:'+91 9028026505'
            }
        };
        var response=await updateRecord(recordInput);
        console.log(response);
        console.log('hie');
    }

    async onDeleteRecord(event){
        var recordId='003dL00001KufCXQAZ';
        var response=await deleteRecord(recordId);
        console.log(response);
    } */

   /*  mc;
    

    constructor(){
        super();
        console.log('inside constructor');
    }
 */
    /* connectedCallback(){
        this.mc=createMessageContext();
    } */

    //renderedCallback(){
     /*    this.template.querySelector('.b1').addEventListener('send',(event)=>{
            console.log('b1');
        });

        this.template.addEventListener('send',(event)=>{
            console.log(event.detail.age);
        });


        this.addEventListener('send',(event)=>{
            console.log(event.detail.name+' '+event.detail.age);
        });


        this.template.querySelector('.b2').addEventListener('send',(event)=>{
            console.log('Saurabh');
        }); */
    
       /*  if(this.count==0){
            console.log(this.count);
             //this.template.querySelector('.b1').addEventListener('send',this.handler.bind(this));
             //this.template.querySelector('.card').addEventListener('send',this.handler);
              this.template.addEventListener('send',(event)=>{
                console.log('good');
                console.log(event.detail.name+' helo');
             }); 

            this.template.addEventListener('send',this.handler);
            this.addEventListener('send',this.handlerr); 
        }*/

    //}
/* 
    name='saurabh';

    handler=(event)=>{
        console.log('2');
        console.log(event.detail.name+' '+event.detail.age);
        console.log('heeloo');
        console.log(event.currentTarget);
        console.log(event.target);
    }

    handlerr=(event)=>{
        console.log('1');
        console.log('inside');
        console.log(event.currentTarget);
        console.log(event.target);
    }
 */

  /*   handler(event){
        //event.stopPropagation();
        event.stopImmediatePropagation();
        console.log(event.detail.name+' '+event.detail.age);
        console.log(event.currentTarget);
        console.log(event.target);
        console.log(event.composedPath());
        //event.stopPropagation();
    } */


/* 
    send(event){
        let evt=new CustomEvent('send',{
            detail:{
                name:'saurabh',
                age:23
            },
            bubbles:true,
            composed:true,
            cancelable:true
        });

        let bt=this.template.querySelector('.b1');
        bt.dispatchEvent(evt);
        //this.template.querySelector('.b2').dispatchEvent(evt);
    }

    count=0;

    removeListener(event){
        console.log('inside');
        this.count=1;

        this.template.querySelector('.card').removeEventListener('send',this.handler);
    }

    onSubmit(event){
        event.preventDefault();
        let elements=event.target.elements;
        console.log(elements);
        console.log(elements.name.value);
        console.log(elements.email.value);
    }

    name='';
    email=''; */

    /* @wire(MessageContext) mc;

    send(event){
        let data={
            Name:'Saurabh',
            Age:24
        }
        publish(this.mc,Channel,data,{
            scope:APPLICATION_SCOPE
        });
        console.log('publcihsed data');
    }
 */
    /* disconnectedCallback(){
        releaseMessageContext(this.mc);

    } */


    
}