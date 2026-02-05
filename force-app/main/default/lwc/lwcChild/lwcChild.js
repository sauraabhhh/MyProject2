import { LightningElement,api,wire,track } from 'lwc';
import {getRecord,getFieldValue,notifyRecordUpdateAvailable} from 'lightning/uiRecordApi';
import Id from '@salesforce/schema/Contact.Id';
import Name from '@salesforce/schema/Contact.LastName';
import {registerRefreshHandler} from 'lightning/refresh';
import templateA from './template.html';
import channel from '@salesforce/messageChannel/newSaurabhChannel__c';
import {publish,subscribe,unsubscribe,MessageContext,createMessageContext,releaseMessageContext} from 'lightning/messageService';

export default class LwcChild extends LightningElement {

    surname='saurabh';
    tempSend(event){
        //this.show.push('d');
        //this.show={...this.show,surname:'parab'};
        let payload={CustomerId:'SKEC-234',CustomerName:'Saurabh Parab'};
        publish(this.mc,channel,payload);
    }

     show={name:'saurabh'};

    renderedCallback(){
        console.log('rendered again');
    }


    //@wire(MessageContext) mc;


    constructor(){
        super();
        this.mc=createMessageContext();
    }


  /*   childname;
    sendData(event){
        console.log('sending');
        console.log(this.template.querySelector('.b1'));
        console.log(this.template.querySelector('[data-id="butt"]'));
        const evt=new CustomEvent('send',{detail:{
            name:'saurabh',
            age:23
        },bubbles:true,composed:true});

        this.template.dispatchEvent(evt);
    }

    errorCallback(error,stack){
        console.log('inside chid error');
        console.log(error);
        console.log(stack);
        console.log('outside chidl error');
    }

    constructor(){
        super();
        console.log(this.childname);
        console.log('inside constructor child');
        console.log(this.isConnected);
        console.log(this);
        console.log(this.template);
        console.log('outside constructor child');
    }
 */
   /*  render(){
        console.log('render()');
        return templateA;
    } */

  /*   disconnectedCallback(){
        console.log('disconnected');
    }


    rend;

    connectedCallback(){
        console.log(this.isConnected);
        console.log(this.childname);
        console.log('inside connected child');
        this.template.addEventListener('childEvent',(event)=>{
            console.log('inside this saurabh');
            console.log(event.detail.rollno);
            console.log('AAAAAAAAAAAAAAAAAAAAAAA');
            this.rend=true;
        });

        console.log('check if present');
        //console.log(this.template.querySelector('.b2'));
        //console.log(this.template.querySelector('lightning-card'));
        console.log(this);
        console.log(this.template);
        console.log('outside connectd child');
    }

    renderedCallback(){
        console.log('inside rendered child');
        console.log('inside rendered');
        console.log(this);
        console.log(this.template);
        console.log(this.template.querySelector('lightning-card'));
        console.log(this.template.querySelector('.b2'));
        let button=this.template.querySelector('.tempB1');
        button.addEventListener('childEvent',(event)=>{
            console.log(event.detail.rollno);
        });
        console.log('outside rendered child');

        console.log('inside render()');

        let button=this.template.querySelector('.tempB1');
        button.addEventListener('childEvent',(event)=>{
            console.log(event.detail.rollno);
        });
        console.log('outside rendered child');
    }
 */

  /*   fireChildEvent(event){
        console.log('fire');
        const evt=new CustomEvent('childEvent',{detail:{
            rollno:201106065
        },bubbles:true,composed:false});

        this.template.querySelector('.b2').dispatchEvent(evt);
        console.log('firing');
    }

    firing(event){
        console.log('firing');
        const evt=new CustomEvent('childEvents',{detail:{
            rollno:201106065
        },bubbles:true,composed:true});

        this.template.querySelector('.tempB1').dispatchEvent(evt)
    }

    surname='parab';

    tempSend(event){
        console.log('sending....');
        this.dispatchEvent(new CustomEvent('childdo'));
    } */


   /*  @api volume;

    volDown(event){

        if(this.volume>0 && this.volume<=100){
            this.volume--;
        }

        const evt=new CustomEvent('voldown',{
            detail:{
            Vol:this.volume
            }
        });
        this.dispatchEvent(evt);
    }


    volUp(event){

        if(this.volume>=0 && this.volume<100){
            this.volume++;
        }
        const evt=new CustomEvent('volup',{
            detail:{
            Vol:this.volume
            }
        });
        this.dispatchEvent(evt);
    } */
/* 
        @api
        volume; */
      /*   data='';

        clear(){
            this.template.querySelector('lightning-input').value='';
            this.data='';
            let evt=new CustomEvent('clear',{detail:{
                data:this.data
            }});
            this.dispatchEvent(evt);
        }

        send(){
            let evt=new CustomEvent('send',{detail:{
                data:this.data
            }});
            this.dispatchEvent(evt);
        }

        getData(event){
            this.data=event.target.value;
        }
 */
   
    //fields=['LastName','Id'];
    /* data;
    lastName;

    

    @wire(getRecord,{recordId:'$recordid',fields:[Name,Id]}) record(result){
        console.log('inside wire');
        if(result.data){
            console.log('inside wire '+this.recordid);
            this.data=result.data;
            console.log(getFieldValue(this.data,Name));
            this.lastName=getFieldValue(this.data,Name);
        }
        else if(result.error){
            console.log(result.error);
        }
    }

    connectedCallback(){
        console.log('inside childd');
        this.regId=registerRefreshHandler(this,()=>{
            console.log('begi');
            console.log('2');

           /*      return new Promise(async (resolve,reject)=>{
                    console.log('inside child');
                        let items=[{
                            recordId:this.recordid
                        }];
    

                        try{
                            const val=await notifyRecordUpdateAvailable(items);
                            console.log('donee');
                            resolve(true);
                        }
                        catch(e){
                            console.log('error');
                            console.log(e);
                            reject(false);
                        }
                }) */

    /*         return new Promise((resolve,reject)=>{
                console.log('resolve');
                resolve(false);
            });
        });
    }

    @api recordid;
 */

   /*  constructor(){
        super();
        console.log('inside constructore');
        console.log('helo'+ this.recordid);
        //console.log('record is'+recordid);
    } */

}