public class GB2B_OrderSummaryHelper {
    
    
public static void updateBudgetGroupOnOrderSummaryForFrontendOrders(Set<Id> orderSummaryIds) {
    // Fetch OrderSummary records with GB2B_Voucher_Code__c populated
    List<OrderSummary> orderSummariesToUpdate = [
        SELECT Id, GB2B_Voucher_Code__c, GB2B_Budget_Group__c
        FROM OrderSummary
        WHERE Id IN :orderSummaryIds
    ];
    
    // Collect Voucher Codes for querying Coupons
    Set<String> voucherCodes = new Set<String>();
    for (OrderSummary orderSummary : orderSummariesToUpdate) {
        if (String.isNotBlank(orderSummary.GB2B_Voucher_Code__c)) {
            voucherCodes.add(orderSummary.GB2B_Voucher_Code__c.trim());
        }
    }

    // Query Coupons where CouponCode matches GB2B_Voucher_Code__c
    Map<String, String> couponBudgetGroupMap = new Map<String, String>();
    if (!voucherCodes.isEmpty()) {
        for (Coupon coupon : [
            SELECT CouponCode, GB2B_Budget_Group__c
            FROM Coupon
            WHERE CouponCode IN :voucherCodes
        ]) {
            if (String.isNotBlank(coupon.GB2B_Budget_Group__c)) {
                couponBudgetGroupMap.put(coupon.CouponCode.trim(), coupon.GB2B_Budget_Group__c);
            }
        }
    }

    // Update OrderSummary records with matching or non-matching Budget Group
    List<OrderSummary> recordsToUpdate = new List<OrderSummary>();
    for (OrderSummary orderSummary : orderSummariesToUpdate) {
        String voucherCode = orderSummary.GB2B_Voucher_Code__c != null ? orderSummary.GB2B_Voucher_Code__c.trim() : null;
        
        if (String.isNotBlank(voucherCode) && couponBudgetGroupMap.containsKey(voucherCode)) {
            // If Voucher Code matches, update Budget Group
            orderSummary.GB2B_Budget_Group__c = couponBudgetGroupMap.get(voucherCode);
        } else {
            // If no match, clear the Budget Group
            orderSummary.GB2B_Budget_Group__c = null;
        }
        recordsToUpdate.add(orderSummary);
    }

    // Perform update if there are changes
    if (!recordsToUpdate.isEmpty()) {
        update recordsToUpdate;
    }
}

public static void updateVoucherCodeOnOrderSummaryForFrontendOrders(Set<Id> orderSummaryIds) {
    // Fetch the Order Item Adjustment Line Summary records related to the Order Summary IDs
    List<OrderItemAdjustmentLineSummary> adjustmentLineItems = [
        SELECT AdjustmentBasisReferenceId, OrderSummaryId
        FROM OrderItemAdjustmentLineSummary
        WHERE OrderSummaryId IN :orderSummaryIds
    ];
    
    // Collect Coupon IDs for querying Voucher Code and Budget Group
    Set<Id> couponIds = new Set<Id>();
    for (OrderItemAdjustmentLineSummary adjItem : adjustmentLineItems) {
        if (adjItem.AdjustmentBasisReferenceId != null) {
            couponIds.add(adjItem.AdjustmentBasisReferenceId);
        }
    }
    
    // Query related Coupons for Voucher Code and Budget Group
    Map<Id, String> couponCodeMap = new Map<Id, String>();
    Map<Id, String> couponBudgetGroupMap = new Map<Id, String>();
    if (!couponIds.isEmpty()) {
        List<Coupon> coupons = [
            SELECT Id, CouponCode, GB2B_Budget_Group__c
            FROM Coupon
            WHERE Id IN :couponIds
        ];
        for (Coupon coupon : coupons) {
            couponCodeMap.put(coupon.Id, coupon.CouponCode);
            couponBudgetGroupMap.put(coupon.Id, coupon.GB2B_Budget_Group__c);
        }
    }
    
    // Query related Order Summaries
    List<OrderSummary> orderSummariesToUpdate = [
        SELECT Id, GB2B_Voucher_Code__c, GB2B_Budget_Group__c
        FROM OrderSummary
        WHERE Id IN :orderSummaryIds
    ];
    
    // Update Voucher Code and Budget Group on Order Summaries
    for (OrderSummary orderSummary : orderSummariesToUpdate) {
        for (OrderItemAdjustmentLineSummary adjItem : adjustmentLineItems) {
            if (adjItem.OrderSummaryId == orderSummary.Id) {
                Id couponId = adjItem.AdjustmentBasisReferenceId;
                if (couponCodeMap.containsKey(couponId)) {
                    String couponCode = couponCodeMap.get(couponId);
                    orderSummary.GB2B_Voucher_Code__c = couponCode;
                    
                    // If GB2B_Voucher_Code__c and CouponCode are the same, populate Budget Group
                    if (orderSummary.GB2B_Voucher_Code__c == couponCode && couponBudgetGroupMap.containsKey(couponId)) {
                        orderSummary.GB2B_Budget_Group__c = couponBudgetGroupMap.get(couponId);
                    }
                    break; // Exit loop once matched
                }
            }
        }
    }
    
    // Perform the update
    if (!orderSummariesToUpdate.isEmpty()) {
        update orderSummariesToUpdate;
    }
}

public static void updateVoucherAndBudgetGroupForOrderOnBehalf(Set<Id> orderSummaryIds) {
    if (orderSummaryIds == null || orderSummaryIds.isEmpty()) {
        return;
    }

    // Step 1: Fetch OrderSummary records where SourceProcess = 'Order On Behalf'
    List<OrderSummary> orderSummariesToUpdate = [
        SELECT Id, PoNumber, GB2B_Voucher_Code__c, GB2B_Budget_Group__c, SourceProcess
        FROM OrderSummary
        WHERE Id IN :orderSummaryIds AND SourceProcess = 'OrderOnBehalf'
    ];

    // Step 2: Collect PoNumbers for Coupon query
    Set<String> poNumbers = new Set<String>();
    for (OrderSummary os : orderSummariesToUpdate) {
        if (String.isNotBlank(os.PoNumber)) {
            poNumbers.add(os.PoNumber.trim());
        }
    }

    // Step 3: Query Coupons matching PoNumbers (CouponCode)
    Map<String, Coupon> couponMap = new Map<String, Coupon>();

    if (!poNumbers.isEmpty()) {
        for (Coupon coupon : [
            SELECT CouponCode, GB2B_Budget_Group__c
            FROM Coupon
            WHERE CouponCode IN :poNumbers
        ]) {
            couponMap.put(coupon.CouponCode.trim(), coupon);
        }
    }

    // Step 4: Update OrderSummary records
    List<OrderSummary> recordsToUpdate = new List<OrderSummary>();

    for (OrderSummary os : orderSummariesToUpdate) {
        String poNumber = os.PoNumber != null ? os.PoNumber.trim() : null;

        if (String.isNotBlank(poNumber) && couponMap.containsKey(poNumber)) {
            Coupon matchedCoupon = couponMap.get(poNumber);
            String newVoucherCode = matchedCoupon.CouponCode;
            String newBudgetGroup = matchedCoupon.GB2B_Budget_Group__c;

            Boolean needsUpdate = false;

            // Populate 'Voucher Code' if changed
            if (os.GB2B_Voucher_Code__c != newVoucherCode) {
                os.GB2B_Voucher_Code__c = newVoucherCode;
                needsUpdate = true;
            }

            // Populate 'Budget Group' if changed
            if (os.GB2B_Budget_Group__c != newBudgetGroup) {
                os.GB2B_Budget_Group__c = newBudgetGroup;
                needsUpdate = true;
            }

            if (needsUpdate) {
                recordsToUpdate.add(os);
            }
        }
    }

    // Step 5: Perform update if necessary
    if (!recordsToUpdate.isEmpty()) {
        update recordsToUpdate;
    }
}


    public static void processOrderSummaries(Map<Id,OrderSummary> orderSummaryMap){
        List< GB2B_OrderCreateCancelMarketingEvent__e> BulkPlatformEventList=new List< GB2B_OrderCreateCancelMarketingEvent__e>();
    
        for(Id orderSummaryId:OrderSummaryMap.keySet()){
            GB2B_OrderCreateCancelMarketingEvent__e Event =new  GB2B_OrderCreateCancelMarketingEvent__e();
            Event.GB2B_OrderSummaryNumber__c=OrderSummaryMap.get(orderSummaryId).OrderNumber;
            Event.GB2B_EventStatus__c=OrderSummaryMap.get(orderSummaryId).Status;
            BulkPlatformEventList.add(Event);
        }
        EventBus.publish(BulkPlatformEventList);
    }
    
    
    //Create Shipmment Record as soon as order summary is created
    public static boolean iscreateShippingRecordRunnning=false;    
    public static void createShippingRecord(list<id>orderSummaryIds){ 
        iscreateShippingRecordRunnning = true;
        List<Shipment> shipmentList=[SELECT id,OrderSummaryID FROM Shipment WHERE OrderSummaryId=:orderSummaryIds]; 
        //checks if shipment record was present previously
        if(shipmentList.isEmpty()){
            List<OrderDeliveryGroupSummary> orderSummaryGroupIds=[SELECT DeliverToName,OrderSummaryId, Id FROM OrderDeliveryGroupSummary WHERE OrderSummaryId=:orderSummaryIds]; 
            List<Shipment>listOfShipmentToBeInserted=new List<shipment>(); 
            for(OrderDeliveryGroupSummary odg:orderSummaryGroupIds){
                Shipment newShipment=new Shipment(ShipToName=odg.DeliverToName,OrderSummaryId=odg.OrderSummaryId);
                listOfShipmentToBeInserted.add(newShipment);
            }
            insert listOfShipmentToBeInserted;
        }
    }  
    
    public static void updateSourceProcessOnOrder(list<id>OrderSummaryIds){
        Set<Id> orderIds = new Set<Id>();
        List<Order> orderListToUpdate = new List<Order>();
        List<OrderSummary> orderSummaryList = new List<OrderSummary>([Select Id,SourceProcess,OriginalOrderId from OrderSummary where Id IN : OrderSummaryIds]);
        for(OrderSummary ordSummaryRecord : orderSummaryList){
            if(ordSummaryRecord.SourceProcess == 'OrderOnBehalf'){
                orderIds.add(ordSummaryRecord.OriginalOrderId);
            }
        }
        List<Order> orderList = new List<Order>([Select Id,GB2B_Source_Process__c from Order where Id IN : orderIds]);
        if(!orderList.isEmpty()){
            for(Order ordRecord : orderList){
                ordRecord.GB2B_Backend_Source__c = 'Order On Behalf';
                orderListToUpdate.add(ordRecord);
            }
        }
        if(!orderListToUpdate.isEmpty()){
            update orderListToUpdate;
        }
    }
    
    
    //Update BudgetGroup field on order summary when order is placed from OrderOnBehalf flow and CSV Bulk Order process.
    public static boolean isUpdateVoucherCodeOnOrderSummaryForOOBFRunning = false; 
    public static void updateVoucherCodeOnOrderSummaryForOOBF(List<Id> listOfOrderSummaryIds){
        isUpdateVoucherCodeOnOrderSummaryForOOBFRunning = true;
        List<OrderSummary> listOfOrderSummaryToBeUpdated = new List<OrderSummary>();
        for(OrderSummary orderSummaryRecord :getOrderSummaryRecords(listOfOrderSummaryIds)){
            if(orderSummaryRecord.SourceProcess == 'OrderOnBehalf' && String.isNotBlank(orderSummaryRecord.PoNumber)){
                orderSummaryRecord.GB2B_Voucher_Code__c = 'PoNumber';
                listOfOrderSummaryToBeUpdated.add(orderSummaryRecord);
            }
        }
        if(!listOfOrderSummaryToBeUpdated.isEmpty()){
            update listOfOrderSummaryToBeUpdated;
        }
    }
    
  // Helper method to get order summary record fields
public static List<OrderSummary> getOrderSummaryRecords(List<Id> listOfOrderSummaryIds) {       
    List<OrderSummary> listOfOrderSummary = [
        SELECT Id, OriginalOrderId,  SourceProcess, PoNumber,GB2B_Budget_Group__c,GB2B_Voucher_Code__c,SalesStoreId, GB2B_Order_Type__c, CreatedDate, GB2B_Warehouse_Shipped_Date__c
          FROM OrderSummary 
         WHERE Id IN :listOfOrderSummaryIds
    ];     
    return listOfOrderSummary;        
}
public static String getStoreName(Id salesStoreId){ return salesStoreId == null ? '' : ([SELECT Name FROM WebStore WHERE Id = :salesStoreId LIMIT 1]).Name; }

}