import { LightningElement } from 'lwc';
import PostOffice from '@salesforce/apex/PostalPincode.getPostOffice';

export default class PostalPincode extends LightningElement {
    pincode;
    data;
    columns;
    checkEmpty;
    showError=false;

    getPincode(event){
        this.pincode=event.target.value;    
    }

    searchPin(){
        if(this.pincode){
            let params={'pincode':this.pincode};
            PostOffice(params).then((result)=>{
                if(result.length>0){
                    console.log(Object.keys(result[0]));
                    this.checkEmpty=true;
                    this.columns=[
                        {label:'Name',fieldName:'Name',type:'text'},
                        {label:'Description',fieldName:'Description',type:'text'},
                        {label:'BranchType',fieldName:'BranchType',type:'text'},
                        {label:'DeliveryStatus',fieldName:'DeliveryStatus',type:'text'},
                        {label:'Circle',fieldName:'Circle',type:'text'},
                        {label:'District',fieldName:'District',type:'text'},
                        {label:'Division',fieldName:'Division',type:'text'},
                        {label:'Region',fieldName:'Region',type:'text'},
                        {label:'Block',fieldName:'Block',type:'text'},
                        {label:'State',fieldName:'State',type:'text'},
                        {label:'Country',fieldName:'Country',type:'text'},
                        {label:'Pincode',fieldName:'Pincode',type:'text'}
                    ];  
                    this.data=result;
                    this.showError=false;
                }
                else{
                    this.checkEmpty=false;
                    this.showError=true;
                }  

            }).catch();
        }
    }

    
}