public without sharing class PostalPincode {

    public String Message;
    public String Status;
    public List<postOffice> PostOffice;

    private static String endpoint ='https://api.postalpincode.in/pincode/';

    @AuraEnabled(cacheable=true)
    public static List<postOffice> getPostOffice(String pincode){
        Http h=new Http();
        HttpRequest req=new HttpRequest();
        req.setMethod('GET');
        req.setEndpoint(endpoint+pincode);

        HttpResponse resp=h.send(req);
        if(resp.getStatusCode()==200){
            List<PostalPincode> pin=(List<PostalPincode>) system.JSON.deserialize(resp.getBody(), List<PostalPincode>.class);
            if(pin[0].Status=='Success')
                return pin[0].PostOffice;
        }
        return new List<postOffice>();
    }
}