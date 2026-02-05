({
    /* ifLoaded : function(component, event, helper) {
        var evt=event.getParams();
        if(evt.changeType=='LOADED'){
            
            console.log('hi'+component.get("v.con.LastName"));
        }
        else if(evt.changeType=='ERROR')
            console.log("error");
        
    },


    handleRecord : function(component,event,helper){
        if(component.get("var.con")){
            console.log('inside');
        }
        else{
            console.log('bye');
        }
    },

    submit :  function(component,event,helper){
        alert('submit');
    },

    onSubmit : function(compoennet,event,helper){
        alert('onsubmit');
    },

    reset : function(compoennet,event,helper){
        alert("hoe"+component.find("ip1").get("v.value"));
    },

    onUpdate :  function(component,event,helper){
        var evt=event.getParams();
        if(evt.changeType=="CHANGED"){
            alert('changed');
            console.log('hie'+evt.changeFields);
        }
        else if(evt.changeType=='LOADED'){
            console.log('loaded');
        }
    },

    edit : function(component,event,helper){
        component.find("editRecord").saveRecord($A.getCallback((saveRecordResult)=>{
            if(saveRecordResult.state=='SUCCESS'){
                console.log('saved');
            }
        }));
    },

    loadData : function(component,event,helper){
        var evt=event.getParams();
        if(evt.changeType=='LOADED'){
            console.log('hie on load');
        }
        else if(evt.changeType=='CHANGED'){
            console.log('changed');
        }
    },

    onSubmitButton: function(compoennt,event,helper){
        compoennt.find("display").saveRecord($A.getCallback((result)=>{
            if(result.state=='SUCCESS'){
                console.log('success');
            }
        }))
    } */

   /*  onsubmit: function(component,event,helper){
        alert('saved');
    },

    onerror: function(component,event,helper){
        alert(error);
    },

    initialise: function(component,event,helper){
        component.find('record').getNewRecord('Contact',null,false,$A.getCallback(()=>{
            alert('creating....');
            console.log(component.get("v.con,apiName"));
        }));
    },

    saveRecord : function(component,event,helper){
        component.find('record').saveRecord($A.getCallback((srResult)=>{
            if(srResult.state=='SUCCESS'){
                console.log(component.get("v.conObject"));
                console.log('hie');
                console.log(component.get("v.con"));
                alert('saved '+ component.get("v.con.id"));
            }
            else{
                console.log(srResult.state);
            }
        }));
    }, */


    /* removed: function(component,event,helper){
       var evt=event.getParams();
       if(evt.changeType=='REMOVED'){
        console.log('second');
        console.log('remove');
        console.log(component.get("v.con"));
        console.log(component.get("v.conObject"));
       }
    },

    deletion :function(component,event,helper){
        component.find("del").deleteRecord($A.getCallback((result)=>{
                if(result.state=="SUCCESS"){
                    console.log('first');
                    console.log('deleted');
                    console.log(component.get("v.con"));
                    console.log(component.get("v.conObject"));
                    alert(component.get("v.con.id"));
                }
        }));
    } */

     onEvent: function(component,event,helper){
        var change=event.getParams().changeType;
        if(change=='LOADED'){
            console.log('loaded');
        }
        else if(change=='CHANGED'){
            console.log('last');
            console.log(component.get("v.conObject.LastName"));
            console.log(component.get("v.conObject"));
            console.log(component.get("v.con"));
            console.log('chnged');
            component.find("editRecord").reloadRecord();
        }
     },
     
     
     editRecord: function(component,event,helper){
        var l=component.get("v.con");
        console.log('hie'+ l);
        console.log(l);
        component.find("editRecord").saveRecord($A.getCallback((result)=>{
            console.log('first');
            alert('rceord '+component.get("v.conObject.LastName")+' saved');
            reloadRecord();
        }));
     }
})