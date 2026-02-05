({
    showDetails : function(component, event, helper) {

        var name=component.get("v.accName");
        var ph=component.get("v.accPhone");
        var fax=component.get("v.accFax");
        var child=component.find("childCmp");
        child.Details(name,ph,fax);
    }
})