package modules.recharge.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import models.configs.CommonConfig;
   import models.vo.players.ItemVo;
   import modules.recharge.iface.IRecharge;
   import modules.utils.Unify;
   
   public class RechargeFirst extends RechargeBasic implements IRecharge
   {
      
      public function RechargeFirst()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("first");
         super.render();
         rechargeId = CommonConfig.firstRecharge;
         setConfigVo();
         createPropBody();
         initView();
         update();
      }
      
      protected function createPropBody() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemVo = null;
         onePageNum = rewardVo.itemIds.length;
         propMessage = createPropBodyMessage(511,308,onePageNum,onePageNum,5,5);
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new ItemVo();
            _loc1_.setItemIdNum(rewardVo.itemIds[_loc2_],rewardVo.itemNums[_loc2_]);
            propMessage.propBodys[_loc2_].addPropByItemVo(_loc1_);
            _loc2_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      override public function update() : void
      {
         var _loc1_:Object = RechargeManager.getIns().getDataById(rechargeId);
         Unify.hide(ylqIcon);
         Unify.hide(btnGetReward);
         if(_loc1_)
         {
            if(_loc1_.status == 1)
            {
               Unify.hide(btnRecharge);
               Unify.show(btnGetReward);
            }
            else if(_loc1_.status == 2)
            {
               Unify.hide(btnRecharge);
               Unify.hide(btnGetReward);
               Unify.show(ylqIcon);
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

