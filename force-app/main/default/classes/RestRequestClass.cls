public with sharing class RestRequestClass {
    public Static Void getData(){
        Http h=new Http();
        HttpRequest req=new HttpRequest();
        String name=EncodingUtil.urlEncode('Virat Kohli', 'UTF-8');
        req.setEndpoint('callout:provider_org/services/apexrest/Contacts?Name='+name);
        req.setMethod('GET');
        req.
        HttpResponse res=h.send(req);
        if(res.getStatusCode()==200){
            System.debug('hie');
            System.debug(res.getBody());
            System.debug('hie');
        }
        else{
            System.debug('Failed');
        }
    }
}