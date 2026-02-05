public class MainClass implements database.Batchable<Account>,database.stateful,system.schedulable{
    public integer size;
    public MainClass(){
        size=0;
    }
    public iterable<Account> start(database.batchableContext bc){
      Account []a=[SELECT name,Phone FROM Account WHERE name='parabsanjay'];
      return a;
    }


    public void execute(database.batchableContext bc,list<Account> acc){
        list<Account> accts=new list<Account>();
        for(Account a:acc){
            if(a.Phone==null){
                a.Phone='902802';
                accts.add(a);
            }
        }   
        System.debug(accts.size());
        size=size+accts.size(); 
        System.debug('batch size ='+size);
        database.saveResult [] res=database.update(accts,true);
    }

    public void finish(database.batchableContext bc){
        System.debug('batch zise in finish '+size);
        AsyncApexJob a=[SELECT id,status FROM AsyncApexJob WHERE Id=:bc.getJobId()];
        list<string> rec=new list<string>{'saurabhsp029@gmail.com'};
        messaging.singleEmailMessage email= new messaging.singleEmailMessage();
        email.setToAddresses(rec);
        email.setSubject('batch apex complete');
        String body='id :'+a.ID + ' Status :'+a.status+' total records :'+size;
        email.setPlainTextBody(body);
        list<messaging.singleEmailMessage> mails=new list<messaging.singleEmailMessage>{email};
        messaging.sendEmail(mails);
    }
    @future
    public static void futureMethod(){
        System.debug('hello, welcome to future method');
    }

    public void execute(system.schedulableContext sc){
        System.debug('your in scheduable context');
        database.executeBatch(this,3);
    }
}/*

public class MainClass implements system.queueable{
    private list<Account> acc;
    public MainClass(list<Account> acc){
        this.acc=acc;
    }
    public void execute(System.queueableCOntext qc){
        for(Account a:acc){
            System.debug(a.name);
        }
        System.debug('inside the second queueable class');
        System.attachFinalizer(new innerClass());
        System.debug(qc.getJobId());
    }

   
  public class innerClass implements system.finalizer{
    public void execute(System.FinalizerContext fc)
    {
        System.debug(fc.getAsyncApexJobId());
        System.debug(fc.getResult());
        System.debug(ParentJobResult.success);
        System.debug('finalizer class method');
        System.debug('ur in the finalizer');
    }
  }
}

*/





    
list<OrderSummary> os=[SELECT CurrencyIsoCode,id,OriginalOrderId,OwnerId,orderNumber FROM OrderSummary wHERE id in ('1OsQJ000000gLuT0AU','1OsQJ000000gdJV0AY')];










select id,GrandTotalAmount, OrderedDate, OrderNumber, OriginalOrderId,OwnerId,Discount__c, SalesStore.Name  from OrderSummary 

public class OrderSummaryDetails {
    public string idOfOrderSummary;
    public String ownerFirstName;
    public String userLangCode;
    public String currencyCode;
    public Id originalOrderId;
    public String billingAddress;
    public String orderNumber;
    public String shippingAddress;
    public String billingCountry;
    public String OrderSummaryNumber;
    public Date OrderDate;
    public String OrderStatus;
    public List<String> orderSummaryProds;
    public String SalesStore;
    public Decimal Discount;
    public Decimal GrandTotal;
    public Decimal TotalWithoutTax;
    public Decimal ShippingSubTotal;
    public String Email;
    public String TrackingUrl;
    
    public OrderSummaryDetails() {
        orderSummaryProds = new List<String>();
    }
}

 
public static void processOrderSummaries(List<OrderSummary> orderSummaries) {
    List<OrderSummaryDetails> orderSummaryDetailsList = new List<OrderSummaryDetails>();
    
    Set<Id> orderSummaryIds = new Set<Id>();
    Set<Id> orderIds = new Set<Id>();
    Set<Id> userIds = new Set<Id>();
    Set<Id> orderDeliveryGroupSummaryIds = new Set<Id>();
    
    // Collect Ids for querying
    for (OrderSummary os : orderSummaries) {
        orderSummaryIds.add(os.Id);
        if (os.OriginalOrderId != null) {
            orderIds.add(os.OriginalOrderId);
        }
        if (os.OwnerId != null) {
            userIds.add(os.OwnerId);
        }
        orderDeliveryGroupSummaryIds.add(os.Id);
    }

    TotalDeliveryAmountWithTax,TotalDeliveryTaxAmount,TotalAmount
    
    // Query related records
    Map<Id, User> users = new Map<Id, User>([SELECT Id, FirstName,Email, language_codes__c FROM User WHERE Id IN :userIds]);
    Map<Id, Order> orders = new Map<Id, Order>([SELECT Id, BillingStreet, BillingCity, BillingState, BillingPostalCode, BillingCountry, OrderNumber FROM Order WHERE Id IN :orderIds]);
    Map<Id, OrderDeliveryGroupSummary> deliveryGroups = new Map<Id, OrderDeliveryGroupSummary>([SELECT Id, DeliverToAddress, OrderSummaryId FROM OrderDeliveryGroupSummary WHERE OrderSummaryId IN :orderDeliveryGroupSummaryIds]);
    Map<Id,Shimpnet> shipmentDetails=new map<Id,shipmentDetails>([SELECT id,TrackingUrl, ShipToName FROM Shipment WHERE OrderSummaryId IN:orderSummaryIds]);
    
    
    //map delivery group id to delivery address
    Map<id,string> MapIdToDeliveryAddress =new Map<id,string>();
    for(id DeliveryGroupId:deliveryGroups.keySet()){
        string addrs= deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getStreet()+ ' ' +deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getPostalCode()+' '+deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getCity()+' '+ deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getState()+' '+deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getCountry(); 
        MapIdToDeliveryAddress.put(DeliveryGroupId,addrs);
    }
    
    
    
    //map delivery summary id to order delivery group id
    map<id,id> MapSummaryWithDeliverGroup=new map<id,id>();
    for(Id i:deliveryGroups.keyset()){
        MapSummaryWithDeliverGroup.put(deliveryGroups.get(i).OrderSummaryId,i);
    }
    
    
    
    
    Map<Id, List<OrderItemSummary>> orderItemSummariesMap = new Map<Id, List<OrderItemSummary>>();
    List<OrderItemSummary> orderItemSummariesList = new List<OrderItemSummary>();
    
    for (OrderItemSummary item : [SELECT Id, Name, Quantity, TotalPrice, UnitPrice, Product2Id, OrderSummaryId FROM OrderItemSummary WHERE OrderSummaryId IN :orderSummaryIds]) {
        if (!orderItemSummariesMap.containsKey(item.OrderSummaryId)) {
            orderItemSummariesMap.put(item.OrderSummaryId, new List<OrderItemSummary>());
        }
        orderItemSummariesMap.get(item.OrderSummaryId).add(item);
    }
    
    
    
    
    
    // Process each OrderSummary
    for (OrderSummary os : orderSummaries) {
        OrderSummaryDetails osDetails = new OrderSummaryDetails();
        osDetails.OrderSummaryNumber = os.OrderNumber;
        osDetails.originalOrderId = os.OriginalOrderId;
        osDetails.currencyCode=os.CurrencyIsoCode;
        osDetails.idOfOrderSummary=os.Id;
        osDetails.OrderDate=os.OrderedDate.date();
        osDetails.SalesStore=os.SalesStore.Name;
        osDetails.Discount=os.Discount__c;
        osDetails.OrderStatus=os.Status;
        osDetails.GrandTotal=os.GrandTotalAmount;
        osDetails.TotalWithoutTax=os.TotalWithoutTax;
        osDetails.TrackingUrl=shipmentDetails.get(os.Id).TrackingUrl;
        // Get User Details
        if (users.containsKey(os.OwnerId)) {
            User user = users.get(os.OwnerId);
            osDetails.ownerFirstName = user.FirstName;
            osDetails.userLangCode = user.language_codes__c;
            osDetails.Email=user.Email;
        }
        // Get Order Details
        if (orders.containsKey(os.OriginalOrderId)) {
            Order order = orders.get(os.OriginalOrderId);
            osDetails.billingAddress = order.BillingStreet + ', '+order.BillingPostalCode+ ', ' + order.BillingCity + ', ' + order.BillingState + ', ' + order.BillingCountry;
            osDetails.orderNumber = order.OrderNumber;
            osDetails.billingCountry=order.BillingCountry;
        }
        
        
        
        // Get Shipping Address
        
        if (MapSummaryWithDeliverGroup.containsKey(os.Id)) {
            //system.debug(deliveryGroups.get(MapSummaryWithDeliverGroup.get(os.Id)).DeliverToState);
            //system.debug('hie'+deliveryGroups.get(MapSummaryWithDeliverGroup.get(os.Id)).DeliverToAddress);
            //osDetails.shippingAddress = deliveryGroups.get(MapSummaryWithDeliverGroup.get(os.Id)).DeliverToState;
            osDetails.shippingAddress=MapIdToDeliveryAddress.get(MapSummaryWithDeliverGroup.get(os.Id));
            
        }
        
        // Get Order Summary Products
        if (orderItemSummariesMap.containsKey(os.Id)) {
            List<String> productNames = new List<String>();
            for (OrderItemSummary item : orderItemSummariesMap.get(os.Id)) {
                if(item.Name!='FREE shipping'){
                    productNames.add(item.Name);
                    orderItemSummariesList.add(item);
                }
            }
            osDetails.orderSummaryProds = productNames;
        }
        
        orderSummaryDetailsList.add(osDetails);
    }
    
    // Serialize Order Products (if needed)
    List<String> translatedProds = SerializeOrderProducts.serializeOrderProducts(orderItemSummariesList);
    for (String str : translatedProds) {
        //System.debug('Serialized Product: ' + str);
    }
    
    map<id,OrderSummaryDetails> mapping=new map<id,orderSummaryDetails>();
    for(integer i=0;i<orderSummaryDetailsList.size();i++){
        mapping.put(orderSummaryDetailsList[i].idOfOrderSummary,orderSummaryDetailsList[i]);
     /*   System.debug('Owner Name: '+ orderSummaryDetailsList[i].ownerFirstName);
        System.debug('User Lang code: '+ orderSummaryDetailsList[i].userLangCode);
        System.debug('Currency Code: '+ orderSummaryDetailsList[i].currencyCode);
        System.debug('Original order Id: '+ orderSummaryDetailsList[i].originalOrderId);
        System.debug('Order Number: '+ orderSummaryDetailsList[i].orderNumber);
        System.debug('Order Summary Number: '+ orderSummaryDetailsList[i].orderSummaryNumber);
        System.debug('Billing Address: '+ orderSummaryDetailsList[i].billingAddress);
        System.debug('Shipping Address: '+orderSummaryDetailsList[i].shippingAddress);
        System.debug('BillingCountry: '+ orderSummaryDetailsList[i].billingCountry);
        System.debug('Products orderd '+orderSummaryDetailsList[i].orderSummaryProds);*/
    }

    list<Order_Cancel_Event__e> bulkPlatformEventList=new list<Order_Cancel_Event__e>();
for(id i:mapping.keySet()){
    Order_Cancel_Event__e event =new Order_Cancel_Event__e();
    event.Billing_Country__c=mapping.get(i).billingCountry;
    event.Billing_Address__c=mapping.get(i).billingAddress;;
    event.Discount__c=mapping.get(i).Discount;
    event.EmailAddress__c=mapping.get(i).Email;
    event.First_Name__c=mapping.get(i).ownerFirstName;
    event.Iso_Currency__c=mapping.get(i).currencyCode;
    event.language_codes__c=mapping.get(i).userLangCode;
    //event.Notify_order_status_update__c=;
    event.Order_Date__c=mapping.get(i).OrderDate;	
    event.Order_ID__c=mapping.get(i).originalOrderId; 
    event.Order_Products__c=mapping.get(i).orderSummaryProds;
    event.Order_status__c=mapping.get(i).OrderStatus;	
    event.Sales_Store__c=mapping.get(i).SalesStore;   
    event.Tracker_Order_Link__c=mapping.get(i).TrackingUrl;
    event.Total_Incl_Vat__c=mapping.get(i).GrandTotal;
    event.Subtotal_Excl_Vat__c=mapping.get(i).TotalWithoutTax;
    event.Shipping_processing_Exl_VAT__c=mapping.get(i).ShippingSubTotal;
    event.Shipping_Address__c=mapping.get(i).shippingAddress;
    bulkPlatformEventList.add(event);
}

}
TotalDeliveryAmountWithTax-TotalDeliveryTaxAmount
public string idOfOrderSummary;

public String orderNumber;

public String OrderSummaryNumber;


TotalDeliveryAmountWithTax,TotalDeliveryTaxAmount,TotalAmount




/*jwndodjofo3*/




public List<String> orderSummaryProds;




public static void processOrderSummaries(List<OrderSummary> orderSummaries) {
    List<OrderSummaryDetails> orderSummaryDetailsList = new List<OrderSummaryDetails>();
    
    Set<Id> orderSummaryIds = new Set<Id>();
    Set<Id> orderIds = new Set<Id>();
    Set<Id> userIds = new Set<Id>();
    Set<Id> orderDeliveryGroupSummaryIds = new Set<Id>();
    
    // Collect Ids for querying
    for (OrderSummary os : orderSummaries) {
        orderSummaryIds.add(os.Id);
        if (os.OriginalOrderId != null) {
            orderIds.add(os.OriginalOrderId);
        }
        if (os.OwnerId != null) {
            userIds.add(os.OwnerId);
        }
        orderDeliveryGroupSummaryIds.add(os.Id);
    }
    
    // Query related records
    Map<Id, User> users = new Map<Id, User>([SELECT Id, FirstName,Email, language_codes__c FROM User WHERE Id IN :userIds]);
    Map<Id, Order> orders = new Map<Id, Order>([SELECT Id, BillingStreet, BillingCity, BillingState, BillingPostalCode, BillingCountry, OrderNumber FROM Order WHERE Id IN :orderIds]);
    Map<Id, OrderDeliveryGroupSummary> deliveryGroups = new Map<Id, OrderDeliveryGroupSummary>([SELECT Id, DeliverToAddress, OrderSummaryId FROM OrderDeliveryGroupSummary WHERE OrderSummaryId IN :orderDeliveryGroupSummaryIds]);
    Map<Id,Shipment> shipmentDetails=new map<Id,shipment>([SELECT id,TrackingUrl, ShipToName FROM Shipment WHERE OrderSummaryId IN:orderSummaryIds]);
    
    
    //map delivery group id to delivery address
    Map<id,string> MapIdToDeliveryAddress =new Map<id,string>();
    for(id DeliveryGroupId:deliveryGroups.keySet()){
        string addrs= deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getStreet()+ ' ' +deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getPostalCode()+' '+deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getCity()+' '+ deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getState()+' '+deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getCountry(); 
        MapIdToDeliveryAddress.put(DeliveryGroupId,addrs);
    }
    
    
    
    //map delivery summary id to order delivery group id
    map<id,id> MapSummaryWithDeliverGroup=new map<id,id>();
    for(Id i:deliveryGroups.keyset()){
        MapSummaryWithDeliverGroup.put(deliveryGroups.get(i).OrderSummaryId,i);
    }
    
    
    
    
    Map<Id, List<OrderItemSummary>> orderItemSummariesMap = new Map<Id, List<OrderItemSummary>>();
    List<OrderItemSummary> orderItemSummariesList = new List<OrderItemSummary>();
    
    for (OrderItemSummary item : [SELECT Id, Name, Quantity, TotalPrice, UnitPrice, Product2Id, OrderSummaryId FROM OrderItemSummary WHERE OrderSummaryId IN :orderSummaryIds]) {
        if (!orderItemSummariesMap.containsKey(item.OrderSummaryId)) {
            orderItemSummariesMap.put(item.OrderSummaryId, new List<OrderItemSummary>());
        }
        orderItemSummariesMap.get(item.OrderSummaryId).add(item);
    }
    
    
    
    
    
    // Process each OrderSummary
    for (OrderSummary os : orderSummaries) {
        OrderSummaryDetails osDetails = new OrderSummaryDetails();
        osDetails.OrderSummaryNumber = os.OrderNumber;
        osDetails.originalOrderId = os.OriginalOrderId;
        osDetails.currencyCode=os.CurrencyIsoCode;
        osDetails.idOfOrderSummary=os.Id;
        osDetails.OrderDate=os.OrderedDate.Date();
        osDetails.SalesStore=os.SalesStore.Name;
        osDetails.Discount=os.Discount__c;
        osDetails.OrderStatus=os.Status;
        osDetails.GrandTotal=os.GrandTotalAmount;
        osDetails.TotalWithoutTax=os.TotalAmount;
        osDetails.ShippingSubTotal=os.TotalDeliveryAmountWithTax-os.TotalDeliveryTaxAmount;
        osDetails.TrackingUrl=shipmentDetails.get(os.Id).TrackingUrl;
        // Get User Details
        if (users.containsKey(os.OwnerId)) {
            User user = users.get(os.OwnerId);
            osDetails.ownerFirstName = user.FirstName;
            osDetails.userLangCode = user.language_codes__c;
            osDetails.Email=user.Email;
        }
        // Get Order Details
        if (orders.containsKey(os.OriginalOrderId)) {
            Order order = orders.get(os.OriginalOrderId);
            osDetails.billingAddress = order.BillingStreet + ', '+order.BillingPostalCode+ ', ' + order.BillingCity + ', ' + order.BillingState + ', ' + order.BillingCountry;
            osDetails.orderNumber = order.OrderNumber;
            osDetails.billingCountry=order.BillingCountry;
        }
        
        
        
        // Get Shipping Address
        
        if (MapSummaryWithDeliverGroup.containsKey(os.Id)) {
            //system.debug(deliveryGroups.get(MapSummaryWithDeliverGroup.get(os.Id)).DeliverToState);
            //system.debug('hie'+deliveryGroups.get(MapSummaryWithDeliverGroup.get(os.Id)).DeliverToAddress);
            //osDetails.shippingAddress = deliveryGroups.get(MapSummaryWithDeliverGroup.get(os.Id)).DeliverToState;
            osDetails.shippingAddress=MapIdToDeliveryAddress.get(MapSummaryWithDeliverGroup.get(os.Id));
            
        }
        
        // Get Order Summary Products
        if (orderItemSummariesMap.containsKey(os.Id)) {
            List<String> productNames = new List<String>();
            for (OrderItemSummary item : orderItemSummariesMap.get(os.Id)) {
                if(item.Name!='FREE shipping'){
                    productNames.add(SerializeOrderProducts.serializeOrderProducts(item));
                    orderItemSummariesList.add(item);
                }
            }
            osDetails.orderSummaryProds =productNames;
        }
        
        orderSummaryDetailsList.add(osDetails);
    }
    
    // Serialize Order Products (if needed)
    List<String> translatedProds = SerializeOrderProducts.serializeOrderProducts(orderItemSummariesList);
    for (String str : translatedProds) {
        //System.debug('Serialized Product: ' + str);
    }
    
    map<id,OrderSummaryDetails> mapping=new map<id,orderSummaryDetails>();
    for(integer i=0;i<orderSummaryDetailsList.size();i++){
        mapping.put(orderSummaryDetailsList[i].idOfOrderSummary,orderSummaryDetailsList[i]);
     /*   System.debug('Owner Name: '+ orderSummaryDetailsList[i].ownerFirstName);
        System.debug('User Lang code: '+ orderSummaryDetailsList[i].userLangCode);
        System.debug('Currency Code: '+ orderSummaryDetailsList[i].currencyCode);
        System.debug('Original order Id: '+ orderSummaryDetailsList[i].originalOrderId);
        System.debug('Order Number: '+ orderSummaryDetailsList[i].orderNumber);
        System.debug('Order Summary Number: '+ orderSummaryDetailsList[i].orderSummaryNumber);
        System.debug('Billing Address: '+ orderSummaryDetailsList[i].billingAddress);
        System.debug('Shipping Address: '+orderSummaryDetailsList[i].shippingAddress);
        System.debug('BillingCountry: '+ orderSummaryDetailsList[i].billingCountry);
        System.debug('Products orderd '+orderSummaryDetailsList[i].orderSummaryProds);*/
    }

    list<Order_Cancel_Event__e> bulkPlatformEventList=new list<Order_Cancel_Event__e>();
    for(id i:mapping.keySet()){
        Order_Cancel_Event__e event =new Order_Cancel_Event__e();
        event.Billing_Country__c=mapping.get(i).billingCountry;
        event.Billing_Address__c=mapping.get(i).billingAddress;
        event.Discount__c=string.valueOf(mapping.get(i).Discount);
        event.EmailAddress__c=mapping.get(i).Email;
        event.First_Name__c=mapping.get(i).ownerFirstName;
        event.Iso_Currency__c=mapping.get(i).currencyCode;
        event.Language_Code__c=mapping.get(i).userLangCode;
        //event.Notify_order_status_update__c=;
        event.Order_Date__c=mapping.get(i).OrderDate;	
        event.Order_ID__c=mapping.get(i).originalOrderId; 
        event.Order_Products__c=mapping.get(i).orderSummaryProds;
        event.Order_status__c=mapping.get(i).OrderStatus;	
        event.Sales_Store__c=mapping.get(i).SalesStore;   
        event.Tracker_Order_Link__c=mapping.get(i).TrackingUrl;
        event.Total_Incl_Vat__c=mapping.get(i).GrandTotal;
        event.Subtotal_Excl_Vat__c=mapping.get(i).TotalWithoutTax;
        event.Shipping_processing_Exl_VAT__c=string.valueOf(mapping.get(i).ShippingSubTotal);
        event.Shipping_Address__c=mapping.get(i).shippingAddress;
        bulkPlatformEventList.add(event);
    }

}






//ekjfwiehfowejof jwefwefbi




public static void processOrderSummaries(List<OrderSummary> orderSummaries) {
    List<OrderSummaryDetails> orderSummaryDetailsList = new List<OrderSummaryDetails>();
    
    Set<Id> orderSummaryIds = new Set<Id>();
    Set<Id> orderIds = new Set<Id>();
    Set<Id> userIds = new Set<Id>();
    Set<Id> orderDeliveryGroupSummaryIds = new Set<Id>();
    
    // Collect Ids for querying
    for (OrderSummary os : orderSummaries) {
        orderSummaryIds.add(os.Id);
        if (os.OriginalOrderId != null) {
            orderIds.add(os.OriginalOrderId);
        }
        if (os.OwnerId != null) {
            userIds.add(os.OwnerId);
        }
        orderDeliveryGroupSummaryIds.add(os.Id);
    }
    
    // Query related records
    Map<Id, User> users = new Map<Id, User>([SELECT Id, FirstName,Email, language_codes__c FROM User WHERE Id IN :userIds]);
    Map<Id, Order> orders = new Map<Id, Order>([SELECT Id, BillingStreet, BillingCity, BillingState, BillingPostalCode, BillingCountry, OrderNumber FROM Order WHERE Id IN :orderIds]);
    Map<Id, OrderDeliveryGroupSummary> deliveryGroups = new Map<Id, OrderDeliveryGroupSummary>([SELECT Id, DeliverToAddress, OrderSummaryId FROM OrderDeliveryGroupSummary WHERE OrderSummaryId IN :orderDeliveryGroupSummaryIds]);
    Map<Id,Shipment> shipmentDetails=new map<Id,shipment>([SELECT id,TrackingUrl, ShipToName FROM Shipment WHERE OrderSummaryId IN:orderSummaryIds]);
    
    
    //map delivery group id to delivery address
    Map<id,string> MapIdToDeliveryAddress =new Map<id,string>();
    for(id DeliveryGroupId:deliveryGroups.keySet()){
        string addrs= deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getStreet()+ ' ' +deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getPostalCode()+' '+deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getCity()+' '+ deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getState()+' '+deliveryGroups.get(DeliveryGroupId).DeliverToAddress.getCountry(); 
        MapIdToDeliveryAddress.put(DeliveryGroupId,addrs);
    }
    
    
    
    //map delivery summary id to order delivery group id
    map<id,id> MapSummaryWithDeliverGroup=new map<id,id>();
    for(Id i:deliveryGroups.keyset()){
        MapSummaryWithDeliverGroup.put(deliveryGroups.get(i).OrderSummaryId,i);
    }
    
    
    
    
    Map<Id, List<OrderItemSummary>> orderItemSummariesMap = new Map<Id, List<OrderItemSummary>>();
    List<OrderItemSummary> orderItemSummariesList = new List<OrderItemSummary>();
    
    for (OrderItemSummary item : [SELECT Id, Name, Quantity, TotalPrice, UnitPrice, Product2Id, OrderSummaryId FROM OrderItemSummary WHERE OrderSummaryId IN :orderSummaryIds]) {
        if (!orderItemSummariesMap.containsKey(item.OrderSummaryId)) {
            orderItemSummariesMap.put(item.OrderSummaryId, new List<OrderItemSummary>());
        }
        orderItemSummariesMap.get(item.OrderSummaryId).add(item);
    }
    
    
    
    
    
    // Process each OrderSummary
    for (OrderSummary os : orderSummaries) {
        OrderSummaryDetails osDetails = new OrderSummaryDetails();
        osDetails.OrderSummaryNumber = os.OrderNumber;
        osDetails.originalOrderId = os.OriginalOrderId;
        osDetails.currencyCode=os.CurrencyIsoCode;
        osDetails.idOfOrderSummary=os.Id;
        osDetails.OrderDate=os.OrderedDate.Date();
        osDetails.SalesStore=os.SalesStore.Name;
        osDetails.Discount=os.Discount__c;
        osDetails.OrderStatus=os.Status;
        osDetails.GrandTotal=os.GrandTotalAmount;
        osDetails.TotalWithoutTax=os.TotalAmount;
        osDetails.ShippingSubTotal=os.TotalDeliveryAmountWithTax-os.TotalDeliveryTaxAmount;
        osDetails.TrackingUrl=shipmentDetails.get(os.Id).TrackingUrl;
        // Get User Details
        if (users.containsKey(os.OwnerId)) {
            User user = users.get(os.OwnerId);
            osDetails.ownerFirstName = user.FirstName;
            osDetails.userLangCode = user.language_codes__c;
            osDetails.Email=user.Email;
        }
        // Get Order Details
        if (orders.containsKey(os.OriginalOrderId)) {
            Order order = orders.get(os.OriginalOrderId);
            osDetails.billingAddress = order.BillingStreet + ', '+order.BillingPostalCode+ ', ' + order.BillingCity + ', ' + order.BillingState + ', ' + order.BillingCountry;
            osDetails.orderNumber = order.OrderNumber;
            osDetails.billingCountry=order.BillingCountry;
        }
        
        
        
        // Get Shipping Address
        
        if (MapSummaryWithDeliverGroup.containsKey(os.Id)) {
            //system.debug(deliveryGroups.get(MapSummaryWithDeliverGroup.get(os.Id)).DeliverToState);
            //system.debug('hie'+deliveryGroups.get(MapSummaryWithDeliverGroup.get(os.Id)).DeliverToAddress);
            //osDetails.shippingAddress = deliveryGroups.get(MapSummaryWithDeliverGroup.get(os.Id)).DeliverToState;
            osDetails.shippingAddress=MapIdToDeliveryAddress.get(MapSummaryWithDeliverGroup.get(os.Id));
            
        }
        
        // Get Order Summary Products
        if (orderItemSummariesMap.containsKey(os.Id)) {
            List<OrderItemSummary> productNames = new List<OrderItemSummary>();
            for (OrderItemSummary item : orderItemSummariesMap.get(os.Id)) {
                if(item.Name!='FREE shipping'){
                    productNames.add(item);
                    orderItemSummariesList.add(item);
                }
            }
            System.debug(SerializeOrderProducts.serializeOrderProducts(productNames));
            //osDetails.orderSummaryProds =productNames;
        }
        
        orderSummaryDetailsList.add(osDetails);
    }
    
    // Serialize Order Products (if needed)
    List<String> translatedProds = SerializeOrderProducts.serializeOrderProducts(orderItemSummariesList);
    for (String str : translatedProds) {
        //System.debug('Serialized Product: ' + str);
    }
    
    map<id,OrderSummaryDetails> mapping=new map<id,orderSummaryDetails>();
    for(integer i=0;i<orderSummaryDetailsList.size();i++){
        mapping.put(orderSummaryDetailsList[i].idOfOrderSummary,orderSummaryDetailsList[i]);
     /*   System.debug('Owner Name: '+ orderSummaryDetailsList[i].ownerFirstName);
        System.debug('User Lang code: '+ orderSummaryDetailsList[i].userLangCode);
        System.debug('Currency Code: '+ orderSummaryDetailsList[i].currencyCode);
        System.debug('Original order Id: '+ orderSummaryDetailsList[i].originalOrderId);
        System.debug('Order Number: '+ orderSummaryDetailsList[i].orderNumber);
        System.debug('Order Summary Number: '+ orderSummaryDetailsList[i].orderSummaryNumber);
        System.debug('Billing Address: '+ orderSummaryDetailsList[i].billingAddress);
        System.debug('Shipping Address: '+orderSummaryDetailsList[i].shippingAddress);
        System.debug('BillingCountry: '+ orderSummaryDetailsList[i].billingCountry);
        System.debug('Products orderd '+orderSummaryDetailsList[i].orderSummaryProds);*/
    }

    list<Order_Cancel_Event__e> bulkPlatformEventList=new list<Order_Cancel_Event__e>();
    for(id i:mapping.keySet()){
        Order_Cancel_Event__e event =new Order_Cancel_Event__e();
        event.Billing_Country__c=mapping.get(i).billingCountry;
        event.Billing_Address__c=mapping.get(i).billingAddress;
        event.Discount__c=string.valueOf(mapping.get(i).Discount);
        event.EmailAddress__c=mapping.get(i).Email;
        event.First_Name__c=mapping.get(i).ownerFirstName;
        event.Iso_Currency__c=mapping.get(i).currencyCode;
        event.Language_Code__c=mapping.get(i).userLangCode;
        //event.Notify_order_status_update__c=;
        event.Order_Date__c=mapping.get(i).OrderDate;	
        event.Order_ID__c=mapping.get(i).originalOrderId; 
        //event.Order_Products__c=mapping.get(i).orderSummaryProds;
        event.Order_status__c=mapping.get(i).OrderStatus;	
        event.Sales_Store__c=mapping.get(i).SalesStore;   
        event.Tracker_Order_Link__c=mapping.get(i).TrackingUrl;
        event.Total_Incl_Vat__c=mapping.get(i).GrandTotal;
        event.Subtotal_Excl_Vat__c=mapping.get(i).TotalWithoutTax;
        event.Shipping_processing_Exl_VAT__c=string.valueOf(mapping.get(i).ShippingSubTotal);
        event.Shipping_Address__c=mapping.get(i).shippingAddress;
        bulkPlatformEventList.add(event);
    }

}