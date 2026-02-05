({
    myAction : function(component, event, helper) {

    },
    showData : function(component,event,helper){
        component.set("v.fullName",'saurabh');
    },
    clearData : function(component,event,helper){
        component.set("v.fullName",null);
    },
    mul : function(component,event,helper){
        var a=parseInt(component.get("v.Num1"));
        var b=parseInt(component.get("v.Num2"));
        var c=a*b;
        component.set("v.Result",c);
    },
    initialize : function(component,event,helper){
        var a=['template 1','template 2','template 3'];
        component.set('v.templateList',a);
    },
    doSomething :function(component,event,helper){
       var id= event.getSource().getLocalId();
       if(id=='button1'){
           component.set("v.paste",'saurabh');
       }
       
    },
    createAccount: function(component,event,helper){
        var name=component.find("Name").get("v.value");
        var des=component.find("Description").get("v.value");
        var pho=component.find("Phone").get("v.value");
        var action=component.get("c.accCreation");

        action.setParams({"name":name,"des":des,"pho":pho});
        action.setCallback(this,(res)=>{
            if(res.getState()=='SUCCESS'){
                alert(res.getReturnValue());
            }
    
        });
        $A.enqueueAction(action);
    }
})