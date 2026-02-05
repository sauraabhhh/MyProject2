({
    onSubmit : function(component, event, helper) {
        var accDet=component.get("v.acc");
        console.log(accDet);
        var action=component.get("c.getid");
        action.setParams({"acc":accDet});
        console.log(accDet.Name+' '+accDet.Industry);
        action.setCallback(this,(res)=>{
            if(res.getState()=='SUCCESS'){
                console.log(res.getReturnValue());
                var ev=$A.get("e.c:EventApplicationEvent");
                ev.setParam("accId",res.getReturnValue());
                ev.fire();
            }
        });
        $A.enqueueAction(action);
    },
    onClear : function(component,event,helper){
        var ev=$A.get("e.c:EventApplicationOnClear");
        ev.fire();
        component.set("v.acc.Name",'');
        component.set("v.acc.Industry",'');
    }
})