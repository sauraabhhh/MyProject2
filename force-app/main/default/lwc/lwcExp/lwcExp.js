import {wire,LightningElement,api } from 'lwc';
import { getRecord,getFieldValue,createRecord,updateRecord,deleteRecord } from 'lightning/uiRecordApi';
import Id from '@salesforce/schema/Contact.Id';
import Name from '@salesforce/schema/Contact.LastName';
/*import acc_name from '@salesforce/schema/Account.Name';
import acc_Phone from '@salesforce/schema/Account.Phone';
import acc_ind from '@salesforce/schema/Account.Industry';
import acc_id from '@salesforce/schema/Account.Id';
import contactLastName from '@salesforce/schema/Contact.LastName';
import contactPhone from '@salesforce/schema/Contact.Phone';
import con from '@salesforce/schema/Contact';
import conAccId from '@salesforce/schema/Contact.AccountId';
import acc from '@salesforce/schema/Account';
import createAcc from '@salesforce/apex/LwcClass.createAcc'; */
/* const col=[
    {label:'Account Name',fieldName:"Name",type:'text'},
    {label:'Industry',fieldName:acc_ind,type:'text'},
    {label:'Phone',fieldName:acc_Phone,type:'Phone'}
]; */
export default class LwcExp extends LightningElement {
    /*  saveRecord(){
        alert('recordSaved');
        console.log(varr);
    }
    resetRecord(){
        let fields=this.template.querySelectorAll('lightning-input-field');
        fields.forEach((ipt)=>{
            ipt.reset();
        })
    }

    @api recordId;
    acctId=acc_id;
    columns=col;

    @wire
    (getAccount,{Id:'$recordId'}) records;

    showdetail(){
        console.log(acc_Phone);
        console.log('Name'+acc_name);
    } */

   /*  @wire(getRecord,{
        recordId:'$recordId',
        fields:[acc_name,acc_Phone]
    }) resultRecord;

    get showData(){
        return this.resultRecord?getFieldValue(this.resultRecord.data,acc_name):"hello";
    } */
 

  /*   conName;
    conPho;
    onChangePho(event){
        this.conPho=event.target.value;
    }

    onChangeName(event){
        this.conName=event.target.value; */
    /* createRecord(contactRecord).then().catch();
} */
 /*    onChangeDate(event){
        this.conDate=event.target.value;
    }

    onChangeStage(event){
        this.constage=event.target.value;
    } */

   /* 
    hello(){
        console.log('1');

        let fields={[contactLastName.fieldApiName]:this.conName,
            [contactPhone.fieldApiName]:this.conPho,
            [conAccId.fieldApiName]:this.recordId
        };

        console.log('2');

        let recordType={'apiName':'Contact',fields};
        console.log('3');

        createRecord(recordType).then((resolved)=>{
            console.log('hie');
            console.log(resolved.id+ ' hie');
            alert('record created'+ resolved.id +' hello');
        }).catch((reject)=>{
            console.log(reject);
            console.log('hello');
        });

        console.log('4');

        let fieldopp={'StageName':this.constage,'CloseDate':this.conDate,'Name':this.conName,'AccountId':this.recordId};
        console.log('5');
        let oppRecordType={'apiName':'Opportunity','fields':fieldopp};
        console.log('6');
        createRecord(oppRecordType).then((resolve)=>{
            console.log(resolve);
            alert('opp');
        }).catch((err)=>{
            console.log('error found');
            alert(err);
            console.log(err);
        });
        console.log('7');
        console.log('9')
    } */


  /*   @wire(getRecord,
        {recordId:'$recordId',fields:[acc_Phone,acc_name]}
    ) obj({data,error}){
        if(this.recordId){
            console.log('id present');
        }
        if(data){
            this.newdata=data;
        }
        else if(error){
            this.newErr=error;
        }
        else{
            this.er='new error occuredd';
        }
    } */

    /* @api
    recordId;

    val;
    @wire(getRecord,{
        recordId:'$recordId',
        fields:[acc_name,acc_Phone] 
    })acc({data,error}){
        if(data){
            this.val=getFieldValue(data,acc_name);
        }
        else if(error){
            this.val='error';
        }

        else{
            this.val='not found';
        }

    }
    v;
    hot=[];
    @wire(getAccount)accts({data,error}){
        if(data){
            this.v=data;
            console.log(data);
            data.forEach(element => {
                if(element.Rating=='Cold'){
                    this.hot.push(element);
                }
            });
        }
        else if(error){
            alert('erorr');
        }
    } */


   /*  create(){
       var fields={[acc_name.fieldApiName]:this.accname,[acc_Phone.fieldApiNAme]:this.phone};
       let recordtype={'apiName':acc.objectApiName,fields};
        createRecord(recordtype).then(((resolve)=>{
            console.log('hie');
            alert('record created'+resolve.id);
                })).catch((err)=>{
                    console.log('bye');
                alert('error'+err);
        })
    } */



        
    /* accname;
    phone;
    getName(event){
        this.accname=event.target.value;
    }


    getPhone(event){
        this.phone=event.target.value;
        
    }

    dir;
        @wire(getAccount,)obj({data,error}){
            if(data){
                this.dir=data;
                console.log(data);
                console.log(this.dir);
                console.log('inserted');
            }
            else if(error){
                console.log('not');
            }
        }
        update(){
            updateRecord().then().catch();
        } */
 /*    accPho;
    Phone;
    accId;
    paste;
    getAccPho(event){
        this.accPho=event.target.value;
    }

    @wire(getAccount) obj({data,error}){
        if(data){
            this.Phone=data[0].Phone;
            this.accId=data[0].Id;
        }
    }
 */
   /*  update(){
        let fields={'Phone':this.accPho,'Id':this.accId};
        let recordtype={fields};
        console.log('hie');
        updateRecord(recordtype).then((resolve)=>{
            console.log('updated');
        }).catch((err)=>{
            console.log('error');
        });
    } */

       /*  del(){
            let fields=this.accId;
            deleteRecord(fields).then((resolve)=>{
                console.log('deleted');
            }).catch((reject)=>{
                console.log('false');
            });
        } */

   /*  accName;
    getName(event){
        this.accName=event.target.value;
    }

        save(){
            console.log
            console.log(this.accName);
            createAcc({name:this.accName}).then((resolve)=>{
                console.log(resolve);
                console.log('account created');
            }).catch((reject)=>{
                console.log(reject)
                console.log('error');
            });
        } */
     data;
    lastName;
      @wire(getRecord,{recordId:'$recordId',fields:[Name,Id]}) record(result){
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

    @api 
    recordId;

}

  