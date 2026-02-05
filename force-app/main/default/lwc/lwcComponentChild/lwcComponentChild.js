import { LightningElement,api,wire} from 'lwc';
import {getFieldValue, getRecord} from 'lightning/uiRecordApi'
import contName from '@salesforce/schema/Contact.Phone';
import {publish,MessageContext,subscribe,createMessageContext,releaseMessageContext, unsubscribe,APPLICATION_SCOPE} from 'lightning/messageService';
import channelMS from '@salesforce/messageChannel/testMessaging__c';
import CHANNEL from '@salesforce/messageChannel/practiceMessaging__c';

export default class LwcComponentChild extends LightningElement {
   /*  selectedName;
    selectedPhone;

    @api
    recordid;

    
    @wire(getRecord,{recordId:'$recordid', fields:[contName,contPh]}) record({data,err}){
        if(data){
            console.log('hie');
            console.log(data.fields.Name.value);
            this.selectedName=data.fields.Name.value;
            this.selectedPhone=data.fields.Phone.value;
        }
        else{
            console.log('bye');
            console.log(err);
        }
    }
 */
  /*   @api
    vol;
    increase(){
        if(this.vol>=0 && this.vol<100){
            this.vol+=1;
            const evt=new CustomEvent('increase',{
                detail:{
                    vol:this.vol
                }, bubbles:true,composed:true
            });
            console.log('hello');
            this.dispatchEvent(evt);
            console.log('hie');
        }
    }


    decrease(){
        if(this.vol>0 && this.vol<=100){
            this.vol-=1;
            const evt=new CustomEvent('decrease',{detail:{
                vol:this.vol
            },bubbles:true,composed:true}
        );
        this.dispatchEvent(evt);
        }
    } */
/*    renderedCallback(){
    this.template.addEventListener('click',(event)=>{
        console.log('childs');
    })
   } */

   /*  click(event){
        this.template.
        console.log(this.template.querySelectorAll('lightning-button').forEach((b)=>{
            console.log(b);
        }));
        console.log('hies');
        const evt=new CustomEvent('fire',{bubbles:true,composed:true});
        event.target.dispatchEvent(evt);
    }


    connectedCallback(){
        console.log('hie');
        this.template.addEventListener('fire',(event)=>{
            console.log('inside');
            console.log(event.target.name);
        });
    }*/
   /* connectedCallback(){
    this.addEventListener('fire',(event)=>{
        console.log('child');
    });
   } */

   /*  click(event){
        const evt=new CustomEvent('fire',{
            detail:'welcome',bubbles:true,composed:true
        });

        this.dispatchEvent(evt);
    } */

   /*  name;
    assign(event){
        this.name=event.target.value;
   }

   @wire(MessageContext) mc;

   send(event){
    console.log(event.target.name);
    publish(this.mc,channel,{
        Name:this.name
        }
    );
    console.log('published');
   } */

 /*   @wire(MessageContext)mc;

   connectedCallback(){
    subscribe(this.mc,channel,(message)=>{
        console.log(message);
        this.display(message);
    });
   }

   display(mess){
    this.firstname=mess.FirstName;
    this.lastname=mess.LastName;
   }

   firstname;
   lastname; */
   /*  name;
    @wire(MessageContext)mc;

    renderedCallback(){
        console.log(channel);
        subscribe(this.mc,channel,(message)=>{
            this.name=message.Name;
        })
   } */

   /*  value;
    sendData(event){
        console.log('firing an event');
        const evt=CustomEvent('fireEvent',{detail:{
            message:this.value
        },bubbles:true,composed:true});

        this.template.dispatchEvent(evt);
    }

    enterData(event){
        this.value=event.target.value;
    }

    connectedCallback(){
        console.log('connectedCallBack');
        this.template.addEventListener('fireEvent',(event)=>{
            console.log('eventCaught');
        })
    } */

    /* @wire(MessageContext)ms;

    data;
    sendData(event){
        console.log('sending data');
        publish(this.ms,channelMS,{
            name:this.data ||'empty'
        });
    }

    enterData(event){
        this.data=event.target.value;
    }
 */
    constructor(){
        super();
        this.template.addEventListener('sendData',(event)=>{
            console.log('event listened yes child');
        });  
    }
    data;
    //@wire(MessageContext)mc;
    mc=createMessageContext();
    /* message(){
        return createMessageContext();
    } */
    connectedCallback(){
        console.log('hie');
        //let mc=createMessageContext();
        subscribe(this.mc,CHANNEL,(message)=>{
            console.log(message.Name);
            this.data=message.Name;      
        });
    }

    unSub(){
        //unsubscribe(this.mc,CHANNEL);
        releaseMessageContext(this.mc);
    }

    getData(){
        console.log(this.data);
         subscribe(this.mc,CHANNEL,(message)=>{
            console.log(message.Name);
            this.data=message.Name;      
        },{
            scope:APPLICATION_SCOPE
        });
    }
} 