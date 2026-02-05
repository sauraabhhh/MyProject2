({
    show : function(component, event, helper) {
        var a=event.getParam("arguments");
        component.set("v.disPar",a.field);
        console.log(component.get('v.disPar'));
        console.log('hi');
    },


    dis: function(component,event,helper){
        var a=component.get("v.disPar");
        var cmp=component.find('c');
        cmp.showMethod(a);
    }
})