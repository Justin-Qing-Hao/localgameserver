package modules.antiAddiction.view
{
   import models.vo.module.ActivityVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class RewardPanel extends AABasic
   {
      
      public function RewardPanel()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         propMessage = this.createPropBodyMessage(320,268,5,5,25);
         var _loc3_:ActivityVo = Unify.vo(54,"Activity") as ActivityVo;
         var _loc1_:RewardVo = Unify.vo(_loc3_.rewardId,"Reward") as RewardVo;
         _loc2_ = 0;
         while(_loc2_ < _loc1_.itemIds.length)
         {
            propMessage.propBodys[_loc2_].addPropByItemVo(new ItemVo(_loc1_.itemIds[_loc2_],_loc1_.itemNums[_loc2_]));
            _loc2_++;
         }
         this.addPropBodyEvent(propMessage);
      }
   }
}

