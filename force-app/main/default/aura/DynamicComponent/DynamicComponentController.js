({
    getEvent : function(component, event, helper) {
        var a=component.get("v.var");
        if(a==true){
            $A.createComponent(
                "lightning:input",
                {
                    "label":"enter name",
                    "aura:id":"inp1",
                    "onfocus":component.getReference("c.getAlert")
                },
                function(cmp,status,errMess){
                    if(status=='SUCCESS'){
                        var b=component.get("v.body");
                        b.push(cmp);
                        component.set("v.body",b);
                    }
                }
            );
            component.set("v.var","false");
        }
    },

    getAlert :function(component,event,helper){
        component.find("inp1").set("v.value",'hello');
        var a=component.get("v.var1");
        if(a==true){
            $A.createComponent(
                "c:ApplicatonEvent1",
                {},(cmp,status,erroMess)=>{
                    if(status=='SUCCESS'){
                        var b=component.get("v.body");
                            b.push(cmp);
                            component.set("v.body",b);
                    }
                }
            );
            component.set("v.var1","false");
            
        }
    },

    getEvents : function(component,event,helper){
        $A.createComponents(
            [
                [
                    "lightning:input",
                    {
                        "label":"enter the name",
                        "aura:id":"input1"
                    }
                ],
                [
                    "lightning:button",
                    {
                        "type":"submit",
                        "name":"button",
                        "label":"click",
                        "variant":"destructive",
                        "aura:id":"b1",
                        "onclick":component.getReference("c.destroy")
                    }
                ]
            ],
            function(components,status,err){
                console.log('hi');
                if(status=="SUCCESS"){
                    console.log("hie");
                    var b=component.get("v.body");
                    components.forEach((cmp)=>{
                        b.push(cmp);
                    })
                    component.set("v.body",b);
                }
            }
        );
    },

    destroy: function(component,event,helper){
        component.find("b1").destroy();
        component.find("input1").destroy();
    }
})