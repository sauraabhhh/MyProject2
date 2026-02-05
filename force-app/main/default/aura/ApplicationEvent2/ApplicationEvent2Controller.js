({
    contactDetails : function(component, event, helper) {
        var id=event.getParam('accId').Id;
        var action=component.get("c.getcontactdetails");
        action.setParam("id",id);
        action.setCallback(this,(res)=>{
            if(res.getState()=='SUCCESS'){
                component.set("v.data",res.getReturnValue());
            }
        });
        $A.enqueueAction(action);
    },
    initial :   function(component, event, helper){
        var col=[
            {label:"First Name" ,type:"text",fieldName:"FirstName"},
            {label:"Last Name" ,type:"text",fieldName:"LastName"},
            {label:"Email" ,type:"email",fieldName:"Email"}
        ];
        component.set("v.colm",col);
    },
    clear : function(component,event,helper){
        var a=[];
        component.set("v.data",a);
    }
})