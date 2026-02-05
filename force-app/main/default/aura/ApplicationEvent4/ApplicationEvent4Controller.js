({
    initial : function(component, event, helper) {
        var col=[
            {label:"Account Name" ,type:"text",fieldName:"Name"},
            {label:"Rating" ,type:"text",fieldName:"Rating"},
            {label:"Phone" ,type:"phone",fieldName:"Phone"}
        ];
        component.set("v.colm",col);

    },
    details :   function(component,event,helper){
        var id=event.getParam("accId").Id;
        var action=component.get("c.getaccdetail");
        action.setParam("id",id);

        action.setCallback(this,(res)=>{
            if(res.getState()=="SUCCESS"){
                component.set("v.data",res.getReturnValue());
            }
        });
        $A.enqueueAction(action);
    },
    clear : function(component,event,helper){
        var a=[];
        component.set("v.data",a);
    }
})