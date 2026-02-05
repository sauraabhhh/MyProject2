({
    oppDetails : function(component, event, helper) {
        var id=event.getParam('accId').Id;
        var action=component.get("c.getoppdetails");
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
            {label:"Opp Name" ,type:"text",fieldName:"Name"},
            {label:"Stage" ,type:"text",fieldName:"StageName"},
            {label:"Amount" ,type:"currency",fieldName:"Amount"}
        ];
        component.set("v.colm",col);
    },
    clear : function(component,event,helper){
        var a=[];
        component.set("v.data",a);
    }
})