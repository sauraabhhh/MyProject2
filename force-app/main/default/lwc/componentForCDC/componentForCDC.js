import { LightningElement } from 'lwc';
import {subscribe,unsubscribe,onError,setDebugFlag,isEmpEnabled} from 'lightning/empApi';
import {getRecordNotifyChange} from 'lightning/uiRecordApi';

export default class ComponentForCDC extends LightningElement {

    recordArr=[];

    channel='/data/Sales_Rep__chn';

    compoennetVisible=false;

    async performRefresh(event){
        console.log('hello '+this.subscribtion);
        console.log(this.subscribtion);
        console.log('hello');
        let success=await getRecordNotifyChange(this.recordArr);
        console.log(success);
        this.compoennetVisible=false;
    }

    connectedCallback(){
        console.log('saurabh');
        setDebugFlag(true);
        this.handleEvent();
        this.errorHandler();
    }

    renderedCallback(){

    }

    disconnectedCallback(){

    }

   async handleEvent(){
        this.subscribtion=await subscribe(this.channel,-1,(message)=>{
            console.log('handling');
            this.compoennetVisible=true;

         /*    if(message.hasOwnProperty('data')){
               console.log(message.data);
               if(message.data.hasOwnProperty('payload')){
                  console.log(message.data.payload);
                  if(message.data.payload.hasOwnProperty('ChangeEventHeader')){
                    console.log(message.data.payload.ChangeEventHeader);
                    if(message.data.payload.ChangeEventHeader.hasOwnProperty('recordIds')){
                        console.log(message.data.payload.ChangeEventHeader.recordIds);
                        this.recordIds=message.data.payload.ChangeEventHeader.recordIds[0];
                    }
                  }
               }
            } */

            /* console.log('bye');

            console.log(message);
            console.log(message.data);
            console.log(message.data.payload);
            console.log(message.data.payload.ChangeEventHeader);
            //console.log(message.data.payload.ChangeEventHeader.recordIds);
            console.log('goodnight'); */

            let recordIds= message?.data?.payload?.ChangeEventHeader?.recordIds;
            console.log(recordIds);
            console.log(message.data);
            recordIds.forEach((record)=>{
                this.recordArr.push({
                    recordId:record
                });
            });
        });
    }

    async unsub(event){
        console.log('inside');
        await unsubscribe(this.subscribtion,(response)=>{
             console.log('insidehandler');
            console.log(response);
        })
         console.log('out');
    }

    async errorHandler(){
        await onError((err)=>{
            console.log(err);
        })
    }
}   