public with sharing class LoyaltyMemberCurrencyHandler {
    public LoyaltyMemberCurrencyHandler() {

    }
    public static void TierProcessingTriggerOnMemberCurrencyHandler(List<LoyaltyMemberCurrency> oldList,List<LoyaltyMemberCurrency> newList){
          System.debug('in trigger handler');
        List<LoyaltyMemberCurrency> oldMemberCurrency=oldList;
        List<LoyaltyMemberCurrency> newMemberCurrency=newList;

        List<LoyaltyMemberCurrency> currencyUpdatedMembers=new List<LoyaltyMemberCurrency>();
        List<LoyaltyMemberCurrency> newValuesForCurrencyUpdatedMembers=new List<LoyaltyMemberCurrency>();

        for(Integer i=0;i<oldMemberCurrency.size();i++){
            System.debug('inside');
            SYstem.debug(oldMemberCurrency[i].PointsBalance);
            System.debug(newMemberCurrency[i].PointsBalance);
            System.debug(oldMemberCurrency[i].LoyaltyProgramCurrency.Name + oldMemberCurrency[i].LoyaltyProgramCurrencyId);
            if(oldMemberCurrency[i].PointsBalance != newMemberCurrency[i].PointsBalance && oldMemberCurrency[i].LoyaltyProgramCurrencyId=='0lcdL00000025DJQAY'){
                currencyUpdatedMembers.add(oldMemberCurrency[i]);
                newValuesForCurrencyUpdatedMembers.add(newMemberCurrency[i]);
                System.debug('points have changed ready for tier shift');
            }
        }

        List<LoyaltyManagement.MemberTierInput> memberTierInput=new List<LoyaltyManagement.MemberTierInput>();

        for(LoyaltyMemberCurrency memberCurrency:currencyUpdatedMembers){
            LoyaltyManagement.MemberTierInputBuilder builder=new LoyaltyManagement.MemberTierInputBuilder();
            builder.setProgramName('MapleMart Rewards');
            builder.setTierGroupName('Maple Tiers');
            builder.setLoyaltyProgramMemberId(memberCurrency.LoyaltyMemberid);
            memberTierInput.add(builder.build());
        }

        Map<String,LoyaltyTier> maps=new Map<String,LoyaltyTier>();

        List<LoyaltyTier> tier=[SELECT name,MinimumEligibleBalance,MaximumEligibleBalance,SequenceNumber FROM LoyaltyTier where LoyaltyTierGroup.name='Maple Tiers' order by SequenceNumber];

        for(LoyaltyTier t:tier){
            maps.put(t.Name,t);
        }

        List<LoyaltyManagement.MemberTierOutput> memberTierOutput=LoyaltyManagement.LoyaltyResources.getTier(memberTierInput);
        List<LoyaltyManagement.MemberTierOutput> successMemberTier=new List<LoyaltyManagement.MemberTierOutput>();

        Map<Id,String> mapMemberWithTier=new Map<Id,String>();    

        for(LoyaltyManagement.MemberTierOutput output:memberTierOutput){
            if(output.isSuccess()){
                System.debug('if success');
                mapMemberWithTier.put(output.getLoyaltyProgramMemberId(), output.getMemberTier());
            }
            else{
                System.debug(output.getErrors());
                System.debug('if fails');
            }
       }

       List<LoyaltyMemberCurrency> membersTierChanged=new List<LoyaltyMemberCurrency>();

       System.debug(maps);

       for(LoyaltyMemberCurrency member:newValuesForCurrencyUpdatedMembers){
            String oldTier=mapMemberWithTier.get(member.LoyaltyMemberid);
            Double min=maps.get(oldTier).MinimumEligibleBalance;
            Double max=maps.get(oldTier).MaximumEligibleBalance;
            if(max!=null){
                if(member.PointsBalance<min || member.PointsBalance>max){
                    membersTierChanged.add(member);
                }   
            }
            else{
                if(member.PointsBalance<min){
                    membersTierChanged.add(member);
                }
            }
        }

        System.debug('hie');

        if(membersTierChanged.size()>0){
            List<LoyaltyManagement.ChangeTierInput> changeTierInput=new List<LoyaltyManagement.ChangeTierInput>();

            for(LoyaltyMemberCurrency member:membersTierChanged){
                for(LoyaltyTier t:tier){
                    if(t.MaximumEligibleBalance!=null && member.PointsBalance>=t.MinimumEligibleBalance && member.PointsBalance<=t.MaximumEligibleBalance){
                        LoyaltyManagement.ChangeTierInputBuilder build=new LoyaltyManagement.ChangeTierInputBuilder();
                        build.setLoyaltyProgramMemberId(member.LoyaltyMemberid);
                        build.setTargetTierName(maps.get(t.Name).Name);
                        build.setTierGroupName('Maple Tiers');
                        build.setProgramName('MapleMart Rewards');
                        changeTierInput.add(build.build());
                        break;
                    }
                    else{
                        LoyaltyManagement.ChangeTierInputBuilder build=new LoyaltyManagement.ChangeTierInputBuilder();
                        build.setLoyaltyProgramMemberId(member.LoyaltyMemberid);
                        build.setTargetTierName(maps.get(t.Name).Name);
                        build.setTierGroupName('Maple Tiers');
                        build.setProgramName('MapleMart Rewards');
                        changeTierInput.add(build.build());
                    }
                }
            }

            List<LoyaltyManagement.ChangeTierOutput> changeTierOutput=LoyaltyManagement.LoyaltyResources.changeTier(changeTierInput);
            for(LoyaltyManagement.ChangeTierOutput output:changeTierOutput){
                if(output.isSuccess()){
                    System.debug('success');
                }
                else{
                    System.debug('failed');
                }
            
            }
        } 
          System.debug('out trigger');   
    }


    @invocableMethod(Label='credits points to member')
    public static void creditPointsToMember(List<TransactionJournal> jounals){

        List<LoyaltyManagement.MemberTierInput> memberTierInput=new List<LoyaltyManagement.MemberTierInput>();

        for(TransactionJournal j:jounals){
            LoyaltyManagement.MemberTierInputBuilder builder=new LoyaltyManagement.MemberTierInputBuilder();
            builder.setProgramName('MapleMart Rewards');
            builder.setTierGroupName('Maple Tiers');
            builder.setLoyaltyProgramMemberId(j.MemberId);
            memberTierInput.add(builder.build());
        }

        List<LoyaltyManagement.MemberTierOutput> memberTierOutput=LoyaltyManagement.LoyaltyResources.getTier(memberTierInput);

        Map<Id,String> mapMemberWithTier=new Map<Id,String>();    

        for(LoyaltyManagement.MemberTierOutput output:memberTierOutput){
            if(output.isSuccess()){
                mapMemberWithTier.put(output.getLoyaltyProgramMemberId(),output.getMemberTier());
            }
        }
        List<LoyaltyManagement.PointsInput> pointsInput=new List<LoyaltyManagement.PointsInput>();

        for(TransactionJournal j:jounals){
            LoyaltyManagement.PointsInputBuilder builder=new LoyaltyManagement.PointsInputBuilder();
            builder.setLoyaltyProgramMemberId(j.MemberId);
            builder.setProgramName('MapleMart Rewards');
            builder.setProgramCurrencyName('Maple Points');
            String tierName=mapMemberWithTier.get(j.MemberId);
            if(tierName=='Silver'){
                 Integer points = (Integer) j.TransactionAmount*1;
                builder.setPoints(points);
            }
            else if(tierName=='Gold'){
                Integer points = (Integer) (j.TransactionAmount*1.25);
                builder.setPoints(points);
            }
            else if(tierName=='Platinum'){
                Integer points = (Integer)(j.TransactionAmount * 1.5);
                builder.setPoints(points);
            }

            builder.setJournalId(j.Id);
            pointsInput.add(builder.build());
        }

        List<LoyaltyManagement.CreditPointsOutput> o=LoyaltyManagement.LoyaltyResources.creditPoints(pointsInput);
        for(LoyaltyManagement.CreditPointsOutput output:o){
            if(output.isSuccess()){
                System.debug('success');
            }
            else{
                System.debug('failed');
            }
        }
    }
}