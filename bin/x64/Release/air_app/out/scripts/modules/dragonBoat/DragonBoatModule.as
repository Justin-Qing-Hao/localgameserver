package modules.dragonBoat
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.DragonBoatRewardVo;
   import models.vo.module.DragonBoatVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   
   public class DragonBoatModule extends BasicModule
   {
      
      private var mcBtn:McMoreButton;
      
      private var btnHelp:SimpleButton;
      
      private var progress:McProgressBar;
      
      private var txtRemain:TextField;
      
      private var txtProp:TextField;
      
      private var txtMeter:TextField;
      
      private var items:Array = [];
      
      private var remainCount:int = 0;
      
      private var boatVo:DragonBoatVo;
      
      private var info:Object = {
         "world":0,
         "my":0,
         "reward":{}
      };
      
      private var unitCon:int = 10000000;
      
      public function DragonBoatModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:DragonBoatRewardVo = null;
         var _loc2_:Item = null;
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.createTitleText(47,555,324,"",403,"left",18,13158);
         this.createTitleText(716,555,324,"",404,"left",18,13158);
         txtProp = this.createTextField(874,329,58,25,"left",18,16777215);
         txtRemain = this.createTextField(385,348,176,25,"center",18,13158);
         txtMeter = this.createTextField(268,380,404,25,"center",18,16777215);
         txtProp.mouseEnabled = true;
         txtMeter.mouseEnabled = true;
         txtProp.addEventListener("mouseOver",onOver);
         txtMeter.addEventListener("mouseOver",onOver);
         mcBtn = this.createMcMoreButton("mcBtn");
         btnHelp = this.getBtn("btn_help");
         btnHelp.addEventListener("mouseOver",onOver);
         progress = this.getMcProgress(mainPanel["progress"]);
         progress.value = 0;
         var _loc4_:Array = [5,20,45,70,100];
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = _loc5_ + 1;
            _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc1_,"DragonBoatReward") as DragonBoatRewardVo;
            _loc2_ = new Item(mainPanel["b" + _loc1_]);
            this.items.push(_loc2_);
            this.addChild(_loc2_);
            _loc2_.count = _loc4_[_loc5_];
            _loc2_.vo = _loc3_;
            _loc2_.txtNum.text = "" + _loc3_.count;
            _loc2_.addEventListener("mouseOver",onOver);
            _loc2_.addEventListener("click",onClick);
            _loc5_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         info.world = param1.total;
         info.my = param1.dragonBoat.distance;
         info.reward = param1.dragonBoat;
         var _loc3_:int = param1.total / 1000;
         var _loc2_:int = int(param1.dragonBoat.distance);
         txtMeter.text = "世界进程：" + _loc3_ + "公里    个人进程：" + _loc2_ + "米";
         _loc3_ = param1.total / unitCon;
         progress.value = _loc3_ / 100;
         boatVo = ItemVoManager.getIns().getConfigVoById(1,"DragonBoat") as DragonBoatVo;
         remainCount = boatVo.freeNum - EveryDaySetting.getIns().dragonBoatFreeNum;
         remainCount = remainCount < 0 ? 0 : remainCount;
         txtRemain.text = "今日剩余挑战次数：" + remainCount;
         this.checkReward();
         this.updateMoney();
         mcBtn.currentPage = remainCount == 0 ? 1 : 0;
      }
      
      private function checkReward() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < this.items.length)
         {
            _loc1_ = this.items[_loc2_];
            if(info.reward[_loc1_.vo.id])
            {
               _loc1_.icon.visible = true;
               _loc1_.buttonMode = false;
               _loc1_.light.visible = false;
            }
            else if(info.world >= _loc1_.vo.worldMeter && info.my >= _loc1_.vo.personMeter)
            {
               if(!_loc1_.icon.visible)
               {
                  _loc1_.light.visible = true;
                  _loc1_.buttonMode = true;
               }
            }
            _loc2_++;
         }
      }
      
      override protected function addMcBtnEvent(param1:McButton) : void
      {
         param1.addEvent();
         param1.isButtonModel = true;
         param1.newAddEventListener("event-up",onMoonHandler);
      }
      
      override protected function removeMcBtnEvent(param1:McButton) : void
      {
         param1.removeEvent();
         param1.isButtonModel = false;
         param1.newRemoveEventListener("event-up",onMoonHandler);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(Unify.checkBagItemCount("item common",1))
         {
            if(remainCount > 0)
            {
               this.newDispatchEvent("event-click",null,"start");
            }
            else
            {
               this.newDispatchEvent("event-click",boatVo.challengeAgainTicket,"startTicket");
            }
         }
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         var _loc7_:TextField = null;
         var _loc3_:Item = null;
         var _loc4_:String = null;
         var _loc2_:String = null;
         var _loc6_:String = null;
         var _loc5_:String = null;
         if(param1.currentTarget is TextField)
         {
            _loc7_ = param1.currentTarget as TextField;
            if(param1.currentTarget == txtProp)
            {
               TipsManager.getIns().showSimpleById(406,_loc7_);
            }
            else
            {
               TipsManager.getIns().showSimple(info.world + "米",_loc7_);
            }
         }
         else if(param1.currentTarget == btnHelp)
         {
            TipsManager.getIns().showSimpleById(401,btnHelp);
         }
         else
         {
            _loc3_ = param1.currentTarget as Item;
            _loc4_ = info.world >= _loc3_.vo.worldMeter ? TipsManager.green("已完成") : TipsManager.red("未完成");
            _loc2_ = info.my >= _loc3_.vo.personMeter ? TipsManager.green("已完成") : TipsManager.red("未完成");
            _loc6_ = int(_loc3_.vo.worldMeter / unitCon) + "万";
            _loc5_ = ItemVoManager.getIns().getTipReplaces(402,[_loc6_,_loc4_,_loc3_.vo.personMeter,_loc2_]);
            _loc5_ = _loc5_ + _loc3_.vo.describe;
            TipsManager.getIns().showSimple(_loc5_,_loc3_);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Item = param1.currentTarget as Item;
         if(_loc2_.light.visible)
         {
            this.newDispatchEvent("event-click",{"rewardId":_loc2_.vo.id},"getReward");
         }
      }
      
      public function updateMoney() : void
      {
         txtProp.text = "" + BagModelManager.getIns().getUseItemNumById(101022010);
      }
      
      public function openWeb() : void
      {
         Unify.openWebByUrl(boatVo.groupWeb);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         super.dispose();
         if(btnHelp)
         {
            btnHelp.removeEventListener("mouseOver",onOver);
            btnHelp = null;
            removeMcBtnEvent(mcBtn);
            mcBtn.dispose();
            mcBtn = null;
            _loc2_ = 0;
            while(_loc2_ < this.items.length)
            {
               _loc1_ = this.items[_loc2_];
               _loc1_.removeEventListener("mouseOver",onOver);
               _loc1_.removeEventListener("click",onClick);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            this.items = null;
            progress.dispose();
            progress = null;
            boatVo = null;
         }
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.DragonBoatRewardVo;
import modules.basic.BasicView;

class Item extends BasicView
{
   
   public var count:int;
   
   public var vo:DragonBoatRewardVo;
   
   public var light:MovieClip;
   
   public var icon:MovieClip;
   
   public var txtNum:TextField;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.addChild(this.mainPanel);
      light = mainPanel["light"];
      icon = mainPanel["icon"];
      light.visible = icon.visible = false;
      setNoMouseEvent(light);
      txtNum = this.createTextField(20,44,33,23,"center",16,16777215,true);
      this.mainPanel.addChild(txtNum);
   }
}
