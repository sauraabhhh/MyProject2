({
    paste : function(component, event, helper) {
        var par=event.getParam('arguments');
        component.set("v.caccName",par.accName);
        component.set("v.caccPhone",par.accPhone);
        component.set("v.caccFax",par.accFax);

    },

    save:function(component,event,helper){
        component.set("v.newRecord.Name",component.get("v.caccName"));
        component.set("v.newRecord.Phone",component.get("v.caccPhone"));
        component.set("v.newRecord.Fax",component.get("v.caccFax"));
        
        component.find('record').saveRecord($A.getCallback((saveRecordResult)=>{
            if(saveRecordResult.state=="SUCCESS"){
                console.log('saved');
            }
        }));
    },

    initisalise: function(component,event,helper){
        console.log('enetr');
        component.find("record").getNewRecord(
            "Account",
            null,
            false,
            $A.getCallback((status)=>{
                console.log('initialised');
            })
           );
    }
})