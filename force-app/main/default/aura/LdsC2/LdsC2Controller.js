({
    initi : function(component, event, helper) {
        component.find("lds").getNewRecord('Contact',null,false,$A.getCallback(()=>{
            alert('initialization success');
        }));
    },
    save: function(component, event, helper) {
        component.find("lds").saveRecord(
            $A.getCallback(function(saveResult) {
                if (saveResult.state === "SUCCESS") {
                    component.find("lds").reloadRecord(true, $A.getCallback(function() {
                        console.log("Reloaded record:", component.get("v.var2"));
                        alert('Record saved with details: ' + component.get("v.var2").Id);
                    }));
                } else {
                    alert('Error saving record.');
                }
            })
        );
    }
    
})