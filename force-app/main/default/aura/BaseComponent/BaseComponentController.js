({
    addAcc : function(component,event,helper){
       /*  console.log('1s');
        component.find("acctLds").saveRecord((saveRecordResult)=>{
            if(saveRecordResult.state=='SUCCESS'){
                console.log('welcone');
                console.log('saved '+component.get("v.createdRecord").id);

                var newAccWrapper = component.get("v.newRecord");
                var newAcc = {
                    Name: newAccWrapper.fields.Name.value,
                    Phone: newAccWrapper.fields.Phone.value,
                };

                var arr=component.get("v.acctArr");
                arr.push(newAcc);
                console.log(newAcc);
                component.set("v.acctArr",arr);
                console.log(component.get("v.acctArr"));

                console.log(component.get("v.cartValue")+1);
                component.set("v.cartValue",component.get("v.cartValue")+1);
                var noCart=component.get("v.cartValue");
                var child=component.find('id1');
                child.cartLabel(noCart); 
                console.log('2s');

                component.find("acctLds").reloadRecord(false,()=>{
                    console.log('saurabh');
                    component.find("acctLds").getNewRecord(
                        "Account",
                        null,
                        false,
                        $A.getCallback(()=>{
                            console.log("object created");
                        })
                    );
                });

                console.log('3s');
            }
        });
        console.log('4s');
 */
    }


   /*  showCart : function(component,event,helper){
        $A.createComponent(
            "c:CartComponent",
            {
                "aura:id":"cart",
                "cartList":component.getReference("v.acctArr")
            },
            function(cmp,status,err){
                if(status=='SUCCESS'){
                    console.log('button created');
                    var body=component.get("v.cartCmp");
                    body.push(cmp);
                    component.set("v.cartCmp",body);
                }
            }
        );
    },

    initialise : function(component, event, helper) {
        $A.createComponent("c:iconComponent",
            {
                "cart":component.getReference("v.cartValue"),
                "aura:id":"id1"
            },
            function(cmp,status,err){
                if(status=='SUCCESS'){
                    console.log("component crated "+component.get("v.cartValue"));
                    console.log(cmp);
                    var body=component.get("v.body");
                    body.push(cmp);
                    component.set("v.body",body);
                }

            }
        );
        component.find("acctLds").getNewRecord(
            "Account",
            null,
            false,
            $A.getCallback(()=>{
                console.log("object created");
            })
        );
    } */
})