({
    fireEvent : function(component, event, helper) {
        var action=component.get("c.CreateAcc");
        var rec=component.get("v.record");
        action.setParam("acc",rec);
        action.setCallback(this,(res)=>{
            if(res.getState()=='SUCCESS' && res.getReturnValue()!=null){
                var ev=component.getEvent("eventHandler");
                console.log('id= '+res.getReturnValue().Id);
                var s=res.getReturnValue().Id;
                ev.setParam("recordId",s);
                ev.fire();
            
               /*  var getaccAction=component.get("c.getAccounts");
                getaccAction.setCallback(this,(result)=>{
                    if(result.getState()=='SUCCESS'){
                        var acctsToDisplay=result.getReturnValue();
                        var ev=component.getEvent("eventHandler");
                        ev.setParams({"accountRecs":acctsToDisplay});
                        ev.fire();
                    }
                });
                $A.enqueueAction(getaccAction); */
            }
        });
        $A.enqueueAction(action);
    }
})