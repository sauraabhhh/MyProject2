import { api, LightningElement,wire } from 'lwc';
import {registerRefreshHandler,registerRefreshContainer,unregisterRefreshHandler,unregisterRefreshContainer,RefreshEvent, REFRESH_ERROR,REFRESH_COMPLETE,REFRESH_COMPLETE_WITH_ERRORS,} from 'lightning/refresh';
import Channel from '@salesforce/messageChannel/Communication__c';


import CHANNEL from '@salesforce/messageChannel/newChannelMessage__c';
import { MessageContext,createMessageContext,releaseMessageContext,subscribe,publish, unsubscribe,APPLICATION_SCOPE } from 'lightning/messageService';

export default class LwcParent extends LightningElement {
    /* vol=90;

    displayVolume=this.vol;
    display(event){
        this.displayVolume=event.detail.Vol;
    } */
   /*  vol=0;
    
    increased(){
        if(this.vol>=0 && this.vol<100){
            this.vol++;
            }
        }

    decreased(){
        if(this.vol>0 && this.vol<=100){
            this.vol--;
            }
    }
 */
/*     data;

    clear(event){
        this.data=event.detail.data;
    }

    send(event){
        this.data=event.detail.data;
    } */

       /*  connectedCallback(){
            console.log('record id id '+this.recordId);
            console.log('inside parent');
            this.regId=registerRefreshContainer(this,async (promises)=>{
                console.log('inside parent handler');
                    const status=await promises;
                    if(status===REFRESH_COMPLETE){
                        console.log('completd');
                    }

                    else if(status===REFRESH_COMPLETE_WITH_ERRORS){
                        console.log('incomplet');
                    }

                    else if(status==REFRESH_ERROR){
                        console.log('error')
                    }

                    else{
                        console.log('not defined');
                    }

                    console.log('outside parent handler');
            });

        }

        disconnectedCallback(){
            unregisterRefreshContainer(this,this.regId);
        }

        regId;

        @api
        recordId; */

        renderedCallback(){
          /*   this.template.addEventListener('send',(event)=>{
                console.log('parent');
                console.log(event.detail.name);
                console.log('practice');
            });

            console.log( this.template.querySelector('lightning-card'));


            this.template.querySelector('lightning-card').addEventListener('send',(event)=>{
                console.log('parent');
                console.log(event.detail.name);
                console.log('parab');
            }); */
        }

       /*  @wire(MessageContext) mc;
        //mc;

        subscribtion;
        recieveData(event){
            console.log('recieve');
            console.log(this.data);
        }


        connectedCallback(){
            //this.mc=createMessageContext();
            this.subscribtion=subscribe(this.mc,Channel,(message)=>{
                console.log('inside handler'+message.Name);
                this.data=message.Name;
            },{
                scope:APPLICATION_SCOPE
            });
        }

        unSub(event){
            console.log('unsubscribing');
            unsubscribe(this.subscribtion);
            console.log('done');
            this.data=null;
            this.subscribtion=null;
        } */

       /*  disconnectedCallback(){
            releaseMessageContext(this.mc);
        } */


        sendDataParent(event){
            console.log('hello');
            let evt=new CustomEvent('parent',{
                detail:{
                    Parent:'Sanjay'
                },bubbles:true,composed:true
            });

            this.template.dispatchEvent(evt);
            console.log('event fired');
        }

        //@wire(MessageContext) mc;
        

        subscription;

        connectedCallback(){
            /* console.log('event listener');
            this.addEventListener('parent',(evt)=>{
                console.log('aikle');
            }) */
            console.log('connected Message context subscribing');
            console.log('connected done');
            this.mc=createMessageContext();
        }

        recieveData(event){
            console.log('context recieved');
            this.subscription=subscribe(this.mc,CHANNEL,(message)=>{
                console.log('subscribing');
                console.log(message.MothersName);
                console.log('out on context');
            },{scope:APPLICATION_SCOPE});

            console.log('out context');
        }

        unsubButton(event){
            console.log('unsubscribe');
            unsubscribe(this.subscription);
        }

        releaseContext(event){
            console.log('context released');
            releaseMessageContext(this.mc);
        }
    }