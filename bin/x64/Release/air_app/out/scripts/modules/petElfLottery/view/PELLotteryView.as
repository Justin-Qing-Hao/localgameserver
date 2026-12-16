package modules.petElfLottery.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.text.TextField;
   import localfix.LocalLotteryUI;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.pet.PetElfLotteryVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   
   public class PELLotteryView extends BasicView
   {
      
      private var vo:PetElfLotteryVo;
      
      private var iconLoad:IconLoad;
      
      private var txtNum:TextField;
      
      private var txtCost:TextField;
      
      private var txtRemain:TextField;
      
      private var txtPropNum:TextField;
      
      private var txtLimit:TextField;
      
      private var freeNum:int = 0;
      
      private var centerLoad:IconLoad;
      
      public function PELLotteryView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("lotteryPanel");
         super.render();
         propMessage = this.createPropBodyMessage(518,71);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(996);
         iconLoad = new IconLoad();
         iconLoad.x = 72;
         iconLoad.y = 111;
         iconLoad.name = "tips";
         mainPanel.addChild(iconLoad);
         help.tip.addDisplayEvent(iconLoad.name,8);
         centerLoad = new IconLoad();
         this.getMc("centerBg").icon.addChild(centerLoad);
         txtNum = this.createTextField(741,541,186,25,"right",18,16755030);
         txtCost = this.createTextField(431,541,113,25,"center",18,16777215,true,13056);
         txtRemain = this.createTextField(393,150,195,28,"center",20,16777215,true,13056);
         txtPropNum = this.createTextField(41,541,195,28,"left",18,16777215,true,13056);
         this.setViewByVo();
         LocalLotteryUI.label(this.mainPanel);
      }
      
      public function setData(param1:Object) : void
      {
         vo = PetHorseManager.getIns().getPetElfLotteryTbs()[int(param1)];
         this.setViewByVo();
      }
      
      private function setViewByVo() : void
      {
         if(vo && mainPanel)
         {
            trace(vo.name);
            this.getMc("centerMc").gotoAndStop(vo.level);
            this.updateReward();
            this.updateNum();
            iconLoad.load(iconLoad.getIconUrlByType("petElfLottery",vo.icon));
            centerLoad.load(centerLoad.getIconUrlByType("petElfLottery",vo.icon1));
            help.tip.updateTip(iconLoad.name,vo.describe);
         }
      }
      
      public function updateReward() : void
      {
         var _loc2_:int = 0;
         var _loc3_:RewardVo = null;
         this.removePropBodyAll(propMessage);
         var _loc1_:int = PetHorseManager.getIns().getSelectPetElfLotteryIndex(vo.id);
         if(_loc1_ >= 0)
         {
            _loc2_ = int(vo.wishRewardId.split(";")[_loc1_]);
            _loc3_ = Unify.vo(_loc2_,"Reward");
            propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc3_.itemIds[0],_loc3_.itemNums[0]));
            this.addPropBodyEvent(propMessage);
         }
      }
      
      public function updateNum() : void
      {
         var _loc5_:int = Number(vo.consume_subType);
         txtCost.text = "消耗：" + ItemVoManager.getIns().getPropName(_loc5_) + "x" + vo.consume_count;
         var _loc3_:int = PetHorseManager.getIns().getPetElfLotterWishNum(vo);
         txtRemain.text = Unify.tip(998,_loc3_);
         var _loc2_:int = 0;
         if(EveryDaySetting.getIns().petElfLottery.hasOwnProperty(vo.id))
         {
            _loc2_ = int(EveryDaySetting.getIns().petElfLottery[vo.id]);
         }
         var _loc4_:int = int(vo.vipFreeNum.split(";")[VipModelManager.getIns().vipLevel]);
         freeNum = _loc4_ - _loc2_;
         if(freeNum > 0)
         {
            txtCost.text = Unify.tip(999,freeNum);
         }
         txtPropNum.text = ItemVoManager.getIns().getPropName(_loc5_) + "：" + BagModelManager.getIns().commonItems.getItemNumById(_loc5_);
         var _loc1_:int = int(EveryDaySetting.getIns().petElfLottery["limit_" + vo.id] || 0);
         _loc1_ = vo.petElfLotteryDayNum - _loc1_;
         txtCost.text += Unify.tip(997,_loc1_);
      }
      
      public function get pvo() : PetElfLotteryVo
      {
         return vo;
      }
      
      public function playEffect() : void
      {
         this.addCover(2);
         this.getMc("waterMc").gotoAndPlay(2);
      }
      
      public function playBg() : void
      {
         if(mainPanel)
         {
            this.getMc("bg").gotoAndPlay(2);
         }
      }
      
      public function get freeNumber() : Boolean
      {
         return freeNum > 0;
      }
      
      public function get hasItem() : Boolean
      {
         if(freeNumber)
         {
            return true;
         }
         var _loc1_:int = int(vo.consume_subType);
         var _loc2_:int = int(vo.consume_count);
         if(!ConsumeManager.getIns().getConsumeVoById(_loc1_,_loc2_).hasItem)
         {
            this.alert(0,"道具不足");
            return false;
         }
         return true;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

