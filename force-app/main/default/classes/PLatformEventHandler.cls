public with sharing class PLatformEventHandler implements EventBus.EventPublishSuccessCallback, EventBus.EventPublishFailureCallback{
    public PLatformEventHandler() {

    }

    public void onSuccess(EventBus.SuccessResult successResult){
        System.debug('inside success');

        System.debug(successResult.getEventUuids());
        
    }


    public void onFailure(EventBus.FailureResult failureResult){
        System.debug('inside failure');

        System.debug(failureResult.getEventUuids());
    }
}