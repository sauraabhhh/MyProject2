({
    showDetails : function(component, event, helper) {
        console.log('inside');
        var par=component.get("v.acc");
        var cmp=component.find('p');
        cmp.showMethod(par);
        console.log('out grand');
    }
})