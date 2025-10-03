trigger AccountTrigger on Account (before insert, after insert ) {
    if(Trigger.isInsert && Trigger.isBefore){
        //Do Logic
        AccountTriggerHandler.beforeInsert(Trigger.new);
    }
     if(Trigger.isInsert && Trigger.isAfter){
        //Do Logic
        AccountTriggerHandler.afterInsert(Trigger.new);

     }
}