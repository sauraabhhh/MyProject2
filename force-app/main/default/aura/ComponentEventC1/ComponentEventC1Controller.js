({
    insertRecord : function(component, event, helper) {
        var colmLabel=[
            {label:'Account Name',fieldName:'Name',type:'text'},
            {label:'Phone',fieldName:'Phone',type:'Phone'},
            {label:'Industry',fieldName:'Industry',type:'text'}
        ];
        component.set("v.colms",colmLabel);
        var action=component.get("c.getAccounts");
        var id=event.getParam("recordId");
        console.log('found'+id);

        action.setParam("accId",id);

        action.setCallback(this,(result)=>{
            if(result.getState()=='SUCCESS'){
                console.log(result.getReturnValue());
                component.set("v.accountRecs",result.getReturnValue());
                console.log(component.get("v.accountRecs"));
            }
        });
        $A.enqueueAction(action);
    }
})