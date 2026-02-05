({
    onClickCreate : function(component, event, helper) {
        var action=component.get("c.CreateAcc");
        var acct=component.get("v.acc");
        action.setParams({"acc":acct});
        action.setCallback(this,(res)=>{
            if(res.getState()=='SUCCESS'){
                alert(res.getReturnValue());
            }
        });
        $A.enqueueAction(action);
    },
    showData : function(component,event,helper){
        var col=[
            {label:"First Name",fieldName:"FirstName",type:"text"},
            {label:"Last Name",fieldName:"LastName",type:"text"},
            {label:"Phone No",fieldName:"Phone",type:"Phone"},
            {label:"Email",fieldName:"Email",type:"email"}
        ];
        component.set("v.column",col);
        var action=component.get("c.getContacts");
        action.setCallback(this,(res)=>{
            console.log('out');
            if(res.getState()=='SUCCESS'){
                console.log('in');
                component.set("v.con",res.getReturnValue());
            }
            console.log('done');
        });
        $A.enqueueAction(action);
    }
})