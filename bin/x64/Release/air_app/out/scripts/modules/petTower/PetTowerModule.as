package modules.petTower
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.PetTowerManager;
   import flash.text.TextField;
   import localfix.LocalPetTrialUI;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RewardVo;
   import models.vo.pet.PetChallengDungeonVo;
   import models.vo.pet.PetChallengeLayerVo;
   import models.vo.pet.PetInfoVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.petTower.view.PTIconView;
   import modules.petTower.view.PTPetView;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class PetTowerModule extends BasicModule
   {
      
      private var myPet:PTPetView;
      
      private var hisPet:PTPetView;
      
      private var mapIcon:PTIconView;
      
      private var txtLayer:TextField;
      
      private var txtCurrLevel:TextField;
      
      private var txtNextLevel:TextField;
      
      private var txtPassTitle:TextField;
      
      private var txtPassContent:TextField;
      
      private var txtRemain:TextField;
      
      private var btnFight:McMoreButton;
      
      private var btnReset:McMoreButton;
      
      private var currLevelVo:PetChallengDungeonVo;
      
      private var currLayerVo:PetChallengeLayerVo;
      
      public function PetTowerModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         mapIcon = new PTIconView(mainPanel);
         this.createText();
         btnFight = this.createMcMoreButton("btn_fight");
         btnReset = this.createMcMoreButton("btn_reset");
         propMessage = this.createPropBodyMessage(588,399,3,3,3);
         myPet = new PTPetView(mainPanel["myPet"]);
         hisPet = new PTPetView(mainPanel["hisPet"]);
         this.updateData();
         this.updateMyTeam();
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(552);
         LocalPetTrialUI.bind(this);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var str:String;
         var sendMessage:*;
         var e:MoonEvent = param1;
         if(e.currentTarget == btnFight)
         {
            this.newDispatchEvent("event-click",btnFight.currentPage,"GO_FIGHT");
         }
         else
         {
            sendMessage = function():void
            {
               newDispatchEvent("event-click",null,"GO_RESET");
            };
            if(btnReset.currentPage == 1)
            {
               str = ItemVoManager.getIns().getTipReplace(555,currLayerVo.resetTicket);
               againSure(0,str).backFunction = sendMessage;
            }
            else
            {
               againSure(554,"确定重置？").backFunction = sendMessage;
            }
         }
      }
      
      public function get param() : Object
      {
         return {"petDungeonId":currLevelVo.id};
      }
      
      private function createText() : void
      {
         this.txtLayer = this.createTextField(635,140,123,30,"center",22,15553536);
         this.txtCurrLevel = this.createTextField(535,194,152,25,"left",18,0);
         this.txtNextLevel = this.createTextField(535,252,152,25,"left",18,0);
         this.txtPassTitle = this.createTextField(535,310,152,25,"left",18,0);
         this.txtPassContent = this.createTextField(535,345,152,25,"left",16);
         this.txtRemain = this.createTextField(519,480,130,23,"left");
      }
      
      public function updateData() : void
      {
         var _loc3_:PetChallengeLayerVo = null;
         var _loc5_:String = null;
         mapIcon.updateData();
         var _loc4_:int = PetTowerManager.getIns().currLayer;
         currLevelVo = PetTowerManager.getIns().currLevelVo;
         currLayerVo = PetTowerManager.getIns().getCurrLayerVo();
         this.txtLayer.text = currLayerVo.layerName;
         var _loc6_:Boolean = PetTowerManager.getIns().canGoNextLayer;
         btnFight.currentPage = _loc6_ ? 1 : 0;
         hisPet.visible = !_loc6_;
         var _loc2_:Array = [propMessage,mainPanel.rewardBg];
         Unify.hideShowNum(_loc2_,!_loc6_,_loc2_.length);
         if(_loc6_)
         {
            _loc3_ = PetTowerManager.getIns().getCurrLayerVo(_loc4_ + 1);
            _loc5_ = _loc3_ ? _loc3_.layerName : "已经是最后一周天";
            this.txtCurrLevel.htmlText = "当前位置：<font color=\'#5F1E05\'>" + currLayerVo.layerName + "</font>";
            this.txtNextLevel.htmlText = "下一位置：<font color=\'#5F1E05\'>" + _loc5_ + "</font>";
            this.txtPassTitle.text = "前往下一周天：";
            this.updateNextText();
         }
         else
         {
            this.txtCurrLevel.htmlText = "当前位置：<font color=\'#5F1E05\'>" + currLevelVo.name + "</font>";
            this.txtNextLevel.htmlText = "当前敌人：";
            this.txtPassTitle.text = "挑战条件：";
            this.updateFightPower();
         }
         var _loc1_:int = currLayerVo.resetNumber - EveryDaySetting.getIns().petDungeonResetCnt;
         txtRemain.text = "今日剩余重置：" + (_loc1_ > 0 ? _loc1_ : 0);
         btnReset.currentPage = _loc1_ > 0 ? 0 : 1;
         this.getBtn("btn_prev").visible = _loc4_ > 1;
         this.updateHisTeam();
         this.updateProp();
         LocalPetTrialUI.decorate(this,this.txtPassContent,this.btnFight,this.btnReset);
      }
      
      private function updateNextText() : void
      {
         var _loc6_:String = fightPower >= currLayerVo.powerLimit ? "#009900" : "#FF3300";
         var _loc4_:String = maxLevel >= currLayerVo.maxPetLevel ? "#009900" : "#FF3300";
         var _loc5_:String = fightPower >= currLayerVo.powerLimit ? "（已满足）" : "（未满足）";
         var _loc3_:String = maxLevel >= currLayerVo.maxPetLevel ? "（已满足)" : "（未满足）";
         var _loc2_:String = TipsManager.selectColor(fightPower + _loc5_,_loc6_);
         var _loc1_:String = TipsManager.selectColor(maxLevel + _loc3_,_loc4_);
         this.txtPassContent.htmlText = ItemVoManager.getIns().getTipReplaces(551,[currLayerVo.powerLimit,_loc2_,currLayerVo.maxPetLevel,_loc1_]);
      }
      
      private function updateFightPower() : void
      {
         this.txtPassContent.text = "推荐战力： " + currLevelVo.recommendPower + "        当前总战力： " + fightPower;
      }
      
      private function get fightPower() : Number
      {
         var _loc4_:int = 0;
         var _loc1_:PetInfoVo = null;
         var _loc3_:Number = 0;
         var _loc2_:Array = PetTowerManager.getIns().petTeams;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc4_];
            if(_loc1_)
            {
               _loc3_ += _loc1_.petItemVo.fightPower;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function get maxLevel() : Number
      {
         var _loc4_:int = 0;
         var _loc1_:PetInfoVo = null;
         var _loc3_:Array = PetTowerManager.getIns().petTeams;
         var _loc2_:Array = [];
         _loc2_.push(0);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            if(_loc1_)
            {
               _loc2_.push(_loc1_.petItemVo.level);
            }
            _loc4_++;
         }
         _loc2_.sort(16);
         _loc2_.reverse();
         return _loc2_[0];
      }
      
      private function updateProp() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:RewardVo = Unify.vo(currLevelVo.rewardId,"Reward") as RewardVo;
         Unify.hide(propMessage.array);
         this.removePropBodyAll(propMessage);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.itemIds.length)
         {
            _loc1_ = Number(_loc3_.itemIds[_loc4_]);
            _loc2_ = Number(_loc3_.itemNums[_loc4_]);
            propMessage.propBodys[_loc4_].visible = true;
            propMessage.propBodys[_loc4_].addPropByItemVo(new ItemVo(_loc1_,_loc2_));
            _loc4_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      public function updateMyTeam() : void
      {
         myPet.setMyPetHead();
         if(PetTowerManager.getIns().canGoNextLayer)
         {
            this.updateNextText();
         }
         else
         {
            this.updateFightPower();
         }
      }
      
      public function updateHisTeam() : void
      {
         hisPet.setHisPetHead(currLevelVo);
      }
      
      override public function dispose() : void
      {
         LocalPetTrialUI.detach(this);
         super.dispose();
      }
   }
}

