({
    assignLabel : function(component, event, helper) {
        var arg=event.getParam('arguments');
        component.set("v.cart",arg.label);
    },

    showCart : function(component,event,helper){ 
        var evt=component.getEvent("cartOnClick");
        evt.fire();
    }
})