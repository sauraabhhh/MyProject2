trigger TierProcessingTriggerOnMemberCurrency on LoyaltyMemberCurrency (after update) {
    if(Trigger.isAfter && Trigger.isUpdate){
        System.debug('in trigger');
        LoyaltyMemberCurrencyHandler.TierProcessingTriggerOnMemberCurrencyHandler(Trigger.old,Trigger.new);
    }
}