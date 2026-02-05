import { LightningElement,track,wire,api } from 'lwc';
import getContact from '@salesforce/apex/RefreshClass.getContact';
import getTheContact from '@salesforce/apex/RefreshClass.getTheContact';
import Id from '@salesforce/schema/Contact.Id';
import Name from '@salesforce/schema/Contact.LastName';
import { updateRecord,notifyRecordUpdateAvailable } from 'lightning/uiRecordApi';
import {refreshApex} from '@salesforce/apex';
import {registerRefreshHandler,registerRefreshContainer,unregisterRefreshHandler,unregisterContainerHandler,RefreshEvent} from 'lightning/refresh';

export default class LightningRefresh extends LightningElement {
    columns=[{label:'Id', fieldName:Id.fieldApiName,type:'text'},
            {label:'Last Name', fieldName:Name.fieldApiName,type:'text',editable:true},
    ];

  /*   @wire(getContact) contacts({data,error}){
        if(data){
            this.con=data;
            console.log(data);
            console.log(Name);
            console.log(Name.fieldApiName);
        }

        else if(error){

        }
    } */

  /*   res;
    draftValues=[];

    @wire(getContact) contacts(result){
        this.res=result;
        console.log(result);
        console.log('result'+ result);

        const {data,error}=result;

           if(data){
            this.con=data;
            console.log(data);
            console.log(Name);
            console.log(Name.fieldApiName);
        }

        else if(error){

        }
    }

    con;
    
    onSave(event){ */
      /*   let name=event.detail.draftValues[0].LastName;
        let id=event.detail.draftValues[0].Id;
        console.log(id);
        console.log('Name = '+name);
        console.log(event.detail);
        console.log('hello');
        this.update(name,id);   */   
        
    /*     let values=event.detail.draftValues;
        let drafts=values.map((val)=>({
                fields:{
                    'Id':val.Id,
                    'LastName':val.LastName
                }
            })
        )

        this.update(drafts);
    }

    async update(values){
        console.log('fields=');

        try{
            await Promise.all(values.map((recordInput => updateRecord(recordInput))));
            this.draftValues= [];
            //await refreshApex(this.res);
            this.template.dispatchEvent(new RefreshEvent());
        }
        catch(error){
            console.log(error);
        }
    }

 */

  /*   connectedCallback(){
        this.regHandler=registerRefreshHandler(this,()=>{
                return newPromise((resolve,reject)=>{
                    refreshApex(this.res);
                    return resolve(true);
                });
        });

        this.regCon=registerRefreshContainer(this,(promise)=>{
                return promise.then((status)=>{
                        if (status === REFRESH_COMPLETE) {
                            console.log("Done!");
                        } else if (status === REFRESH_COMPLETE_WITH_ERRORS) {
                            console.warn("Done, with issues refreshing some components");
                        } else if (status === REFRESH_ERROR) {
                            console.error("Major error with refresh.");
                        }
                })
        });
    }
    constructor(){
        super();
        console.log('hello');
    } */

    @track
    con;
    @track data;

    draftValues=[];

    @wire(getContact) contacts(result){
        this.con=result;

        if(result.data){
            console.log(result.data);
            this.data=result.data;
        }

        else if(result.error){
            console.log(result.error);
        }
    }
    // refreshApex doesnt work on imperative calls
    connectedCallback(){
      /*   console.log('inside');
        getContact().then((resolve)=>{
            console.log('inside contact');
            console.log(resolve);
            this.data=resolve;
        }).catch((reject)=>{
            console.log(reject);
        }); */


        this.saurabh='parab';

        this.registrationId=registerRefreshHandler(this,async ()=>{
            try{
                console.log('captured');
                console.log('1');
                const p=await Promise.all(this.values.map((val)=>(
                        getTheContact(val))
                    ));
                console.log('saurabh');
                console.log(p);
                this.draftValues=[];
                console.log('after captured');
                const notified=await notifyRecordUpdateAvailable(this.ids);
                console.log('notified');
                console.log(notified);    
                /* let res= await getContact();
                console.log('done saurabh');
                console.log(res);
                this.data=res;
                console.log(this.data);
                console.log('doing');
                console.log(this.saurabh); */

                refreshApex(this.con)
                return true;
            }
           catch(error){
               console.log(error);
               return false;
           }
        });
    }

    onSave(event){
        this.draftValues=event.detail.draftValues;
        console.log(event.detail);

      /*   let recordInput={
            fields:{
                [Id.fieldApiName]:this.draftValues[0].Id,
                [Name.fieldApiName]:this.draftValues[0].LastName
            }
        } */

    /*     this.values=this.draftValues.map((drafts)=>{
             return {
                fields:{
                    [Id.fieldApiName]:drafts.Id,
                     [Name.fieldApiName]:drafts.LastName
                }
            }
        }

        ); */


        this.values=this.draftValues.map((drafts)=>{
            return {
                'Id':drafts.Id,
                'name':drafts.LastName
            }
        });


        this.ids=this.draftValues.map((drafts)=>{
            return {
                'recordId':drafts.Id,
            }
        });

        //this.update(values);
        console.log('firing the event');
        this.template.dispatchEvent(new RefreshEvent());
        console.log('event fired');
    }

    values;

    async update(input){
        console.log('entered');
        const p=await Promise.all(input.map((val)=>(
            updateRecord(val))
        ));


       /*  const res= await updateRecord(input); */
        console.log('hie');
        console.log(p);
       /*  const a=await refreshApex(this.con);
        System.debug(a); */
       /*  refreshApex(this.con).then((resolve)=>{
            console.log('hie');
                console.log(resolve);
        }).catch((reject)=>{
                console.log(reject);
        }); */
/* 
        let promise=await refreshApex(this.con);
        console.log(promise); */

        this.draftValues=[];

        //console.log('outside');
    }

    disconnectedCallback(){
        unregisterRefreshHandler(this.registrationId);
    }

    @api
    record;
    
}