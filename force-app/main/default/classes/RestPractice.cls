@RestResource(urlMapping='/Contacts/*')
global with sharing class RestPractice {
    @HttpGet
    global static void allContacts(){
        Map<String,String> request=RestContext.request.params;
        String name=request.get('Name');
        List<Contact> cont=[SELECT Id,name,Phone,email FROM Contact WHERE Name=:name];
        RestResponse res=RestContext.response;
        res.responseBody=Blob.valueOf(JSON.serializePretty(cont,true));
        //return cont;
    }

    @HttpPost
    global static String createContact(){
        try{
            RestRequest request=RestCOntext.request;
            String json=request.requestBody.toString();
            List<Contact> con=(List<Contact>)System.JSON.deserialize(json, List<Contact>.class);
            insert con;
            return 'Inserted';
        }
        catch(Exception e){
            return e.getMessage();
        }
    }

    @HttpPut
    global static String updateRecord(){
        RestResponse resp=RestContext.response;
        try{
            RestRequest Request=RestContext.request;
            String json =Request.requestBody.toString();
            Contact con=(Contact)System.JSON.deserialize(json,Contact.class);
            update con;
            resp.statusCode=200;
            return 'Updated';
        }
        catch(Exception e){
            resp.statusCode=500;    
            return e.getMessage();
        }
    }

    @HttpDelete
    global static String deleteRecord(){
        try{
            RestRequest request=RestContext.request;
            String json=request.requestBody.toString();
            Contact con=(Contact)System.JSON.deserialize(json,Contact.class);
            delete con;
            return 'Deleted'; 
        }

        catch(Exception e){
            return e.getMessage();
        }
    }

    @HttpPatch
    global static String upsertRecord(){
        try{
            RestRequest Request=RestContext.request;
            String json=Request.requestBody.toString();
            List<Contact> con=(List<Contact>)System.JSON.deserialize(json,List<Contact>.class);
            upsert con;
            return 'done';
        }

        catch(Exception e){
            return e.getMessage();
        }
    }
}