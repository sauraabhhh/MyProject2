public with sharing class postOffice {
    @AuraEnabled public String Name;
    @AuraEnabled public String Description;
    @AuraEnabled public String BranchType;
    @AuraEnabled public String DeliveryStatus;
    @AuraEnabled public String Circle;
    @AuraEnabled public String District;
    @AuraEnabled public String Division;
    @AuraEnabled public String Region;
    @AuraEnabled public String Block;
    @AuraEnabled public String State;
    @AuraEnabled public String Country;
    @AuraEnabled public String Pincode;

            public postOffice(String name,String des,String branch,String status,String circle,String dist,String div,String reg,String block,String state,String country,String pincode){
            Name=name;
            Description=des;
            BranchType=branch;
            DeliveryStatus=status;
            Circle=circle;
            District=dist;
            Division=div;
            Region=reg;
            Block=block;
            State=state;
            Country=country;
            Pincode=pincode;
        }
}