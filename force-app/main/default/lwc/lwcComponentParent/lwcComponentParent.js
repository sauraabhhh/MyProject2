import { LightningElement,wire } from 'lwc';
import getContacts from '@salesforce/apex/LwcClass.getContacts';
import { getRecord,getFieldValue } from 'lightning/uiRecordApi';
import conName from '@salesforce/schema/Contact.Name';
import conPhone from '@salesforce/schema/Contact.Phone';
import FirstName from '@salesforce/schema/Contact.FirstName';
import LastName from '@salesforce/schema/Contact.LastName';
import channel from '@salesforce/messageChannel/lwc__c';
import {MessageContext,subscribe,APPLICATION_SCOPE} from 'lightning/messageService';
import ch from '@salesforce/messageChannel/testMessaging__c';
import CHANNEL from '@salesforce/messageChannel/practiceMessaging__c';

export default class LwcComponentParent extends LightningElement {
  /*   @wire(getContacts,{}) contacts;

    get ifNotEmpty(){
        if(this.contacts.data!=null){
            console.log('true');
            return true;
        }
        else{
            console.log('false');
            return false;
        }
    }
 */
   /*  selectedName;
    selectedPhone;
    @wire(getRecord,{recordId:'$recordId',fields:[conName,conPhone]}) record;

    isSelected=false;

    fields=[conName,conPhone];
    onSelected(event){
        this.isSelected=true;
        console.log('hie '+event.detail.id);
        let recordid=event.detail.id;
        let contactRecord=this.contacts.data.find((con)=>{
            return con.Id===recordid;
        });
        this.selectedName=contactRecord.Name;
        this.selectedPhone=contactRecord.Phone;
    } */

   /*  isSelected=false;
    recordId;

    onSelected(event){
        this.isSelected=true;
        this.recordId=event.detail.id;
        console.log(event.detail.id);
    }
 */
   /*  constructor(){
        super();
    } */

  /*   volume=0;


    renderedCallback(){
    //    this.template.addEventListener('increase',this.increase.bind(this));
       this.template.addEventListener('increase',(event)=>{
        console.log('b');
        this.volume=event.detail.vol;
        console.log('hie con vol');
       });
       //  this.template.addEventListener('decrease',this.decrease.bind(this)); 

       this.template.addEventListener('decrease',function(event){
        this.volume=event.detail.vol;
       }.bind(this));

    }
    increase(event){
        console.log('bye');
        this.volume=event.detail.vol;
        console.log('hie con vol');
    }

    decrease(event){
        this.volume=event.detail.vol;
    } */

       /*  save(){
            console.log('welcome');
        } */

   /*      renderedCallback(){
            this.template.addEventListener('click',(event)=>{
                console.log('parent');
            })
        } */

     /*    constructor(){
            super();
            this.template.addEventListener('fire',(event)=>{
                console.log('listened');
                console.log(event.target.name);
            })
        } */

          /*   fire(event){
                console.log('hie');
                console.log(event.target.name);
            } */


    /*     click(event){
            event.target.dispatchEvent(new CustomEvent('fire',{bubbles:true,composed:true}));
        }       


        renderedCallback(){
            console.log('button');
            const btn=this.template.querySelector('lightning-button');
            btn.addEventListener('fire',(event)=>{
                console.log('listened');
        });
        this.template.addEventListener('fire',(event)=>{
            console.log('parent');
        });

        this.addEventListener('fire',(event)=>{
            console.log('compoennt');
        });

        console.log(this.template.querySelector('.neigh').tagName);
        const bttn=this.template.querySelector('.neigh');
        bttn.addEventListener('fire',(event)=>{
            console.log('nei');
    });
    } */

  /*   constructor(){
        super();
        console.log('hie');
         this.addEventListener('fire',(event)=>{
            console.log(event.detail);
            console.log('parent');
        });
    }

    renderedCallback(){
        console.log('bfter');
        this.template.querySelector('lightning-button').addEventListener('fire',(event)=>{
            console.log('hie');
        });
        console.log('after');
    } */

   /*  output;
    
    @wire(MessageContext)mc;
        
    renderedCallback(){
    
    }

    connectedCallback(){
        console.log('created');
        subscribe(this.mc,channel,(message)=>{
            console.log('found');
            console.log(message);
            this.output=message.Name;
        })
    } */
   /* @wire(MessageContext) mc;

    firstName;
    lastName;


    firstNameVal(event){
        this.firstName=event.target.value;
    }


    lastNameVal(event){
        this.lastName=event.target.value;
    }

    save(event){
        console.log('sending..');
        let data={
            FirstName:this.firstName,
            LastName:this.lastName
        };
        publish(this.mc,channel,data);;
        console.log('sent');
    } */
 /*    @wire(MessageContext)mc;

    name;
    insert(event){
        this.name=event.target.value; 
    }

    onSend(event){
        console.log('sent');
        publish(this.mc,channel,{Name:this.name});
        console.log(this.name);
    } */

  /*   constructor(){
        super();
        this.addEventListener('fireEvent',(event)=>{
            console.log('event listened');
            this.data=event.detail.message;
        });
    }
    
    data; */
/* 
    data;

    @wire(MessageContext)mc;
    
    renderedCallback(){
        subscribe(this.mc,ch,(message)=>{
            this.data=message.name;
        },{scope: APPLICATION_SCOPE});
    } */

    constructor(){
        super();  
        this.template.addEventListener('sendData',(event)=>{
            console.log('event listened yes');
        });   
    }
   /*  connectedCallback(){
        this.template.addEventListener('sendData',(event)=>{
            console.log('event listened');
        });   
    } */

    @wire(MessageContext)mc;
    
    connectedCallback(){
        /* subscribe(this.mc,CHANNEL,(message)=>{
            console.log('data is '+message.Name);
        }); */
    }

}