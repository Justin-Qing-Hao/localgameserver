package modules.fairy.view.item
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import controllers.ClickRoleHead;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.fairy.FairyEvolveVo;
   import models.vo.fairy.FairyExpVo;
   import models.vo.fairy.FairyFeedVo;
   import models.vo.fairy.FairyVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McProgressBar;
   
   public class FairyActivate extends BasicView
   {
      
      private var btnUpdown:McMoreButton;
      
      public var btnUpgrade1:SimpleButton;
      
      public var btnUpgrade2:SimpleButton;
      
      public var btnEvolve:SimpleButton;
      
      public var propId:int = 99999;
      
      private var txtStep:TextField;
      
      private var txtLevel:TextField;
      
      private var txtExp:TextField;
      
      private var txtConsumeSprite:TextField;
      
      private var txtConsumeProp:TextField;
      
      private var txtMoneySprite:TextField;
      
      private var txtMoneyProp:TextField;
      
      private var mcProgress:McProgressBar;
      
      private var itemVo:ItemVo;
      
      private var tips1:String;
      
      private var tips2:String;
      
      private var remain:int;
      
      public function FairyActivate(param1:MovieClip)
      {
         this.mainPanel = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         btnUpdown = createMcMoreButton("btnUpdown");
         btnUpgrade1 = getBtn("btnUpgrade1");
         btnUpgrade2 = getBtn("btnUpgrade2");
         btnEvolve = getBtn("btnEvolve");
         txtStep = this.createTextField(213,97,12,20,"center",14,16777215);
         txtConsumeSprite = this.createTextField(222,391,124,20,"center",14);
         txtConsumeProp = this.createTextField(378,391,124,20,"center",14);
         txtMoneySprite = this.createTextField(214,500,127,23,"left",16);
         txtMoneyProp = this.createTextField(374,500,127,23,"left",16);
         txtLevel = this.createTextField(207,351,50,28,"right",20,16777011,true);
         txtExp = this.createTextField(348,355,80,23,"center",16,16777215);
         mcProgress = this.getMcProgress(mainPanel["progress"]);
         mcProgress.value = 0;
         btnUpgrade1.addEventListener("mouseOver",onOver);
         btnUpgrade2.addEventListener("mouseOver",onOver);
      }
      
      override protected function createTextField(param1:int, param2:int, param3:int = 1, param4:int = 1, param5:String = "center", param6:int = 16, param7:uint = 6233605, param8:Boolean = false, param9:uint = 0, param10:String = "") : TextField
      {
         var _loc11_:TextField = TextManager.createTextField(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         mainPanel.addChild(_loc11_);
         return _loc11_;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc3_:FairyExpVo = null;
         var _loc5_:FairyEvolveVo = null;
         itemVo = param1.itemVo;
         var _loc7_:FairyVo = param1.fairyVo;
         var _loc9_:FairyFeedVo = ItemVoManager.getIns().getConfigVoById(itemVo.level,"FairyFeed") as FairyFeedVo;
         var _loc8_:FairyFeedVo = ItemVoManager.getIns().getConfigVoById(propId,"FairyFeed") as FairyFeedVo;
         var _loc4_:PropVo = ItemVoManager.getIns().getConfigVoById(_loc8_.consume_subType) as PropVo;
         var _loc6_:int = itemVo.level;
         if(ItemVoManager.getIns().hasConfigVoById(_loc6_,"FairyExp"))
         {
            _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc6_,"FairyExp") as FairyExpVo;
         }
         else
         {
            _loc3_ = ItemVoManager.getIns().getConfigVoById(itemVo.level,"FairyExp") as FairyExpVo;
         }
         txtStep.text = "" + itemVo.step;
         txtConsumeSprite.text = "消耗灵魂：" + _loc9_.consume_count;
         txtConsumeProp.text = "消耗" + _loc4_.name + "：" + _loc8_.consume_count;
         remain = _loc9_.getFeedDayNum() + VipModelManager.getIns().vipVo.freeFairyFeedNum - EveryDaySetting.getIns()["feedDayNum_" + ClickRoleHead.index];
         txtMoneySprite.text = "灵魂：" + Unify.spirit;
         txtMoneyProp.text = _loc4_.name + "：" + BagModelManager.getIns().getUseItemNumById(_loc4_.id);
         txtLevel.text = Unify.getLevelFormat(itemVo.level);
         txtExp.text = itemVo.exp + "/" + _loc3_.fairyExp;
         mcProgress.value = itemVo.exp / _loc3_.fairyExp;
         tips1 = ItemVoManager.getIns().getTipReplaces(399,[_loc9_.consume_count,remain]);
         tips2 = ItemVoManager.getIns().getTipsContentById(400);
         btnEvolve.visible = false;
         var _loc2_:String = itemVo.id + "_" + itemVo.step;
         if(ItemVoManager.getIns().hasConfigVoById(_loc2_,"FairyEvolve"))
         {
            _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"FairyEvolve") as FairyEvolveVo;
            if(itemVo.level >= _loc5_.evolveLevel)
            {
               btnEvolve.visible = true;
            }
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         if(_loc2_.currentPage == 0)
         {
            this.newDispatchEvent("event-click",{"itemVo":itemVo},4);
         }
         else
         {
            this.newDispatchEvent("event-click",{"itemVo":itemVo},5);
         }
      }
      
      public function putOnDown() : void
      {
         if(userVo.equipments.fairy && userVo.equipments.fairy.entityId == itemVo.entityId)
         {
            btnUpdown.currentPage = 1;
         }
         else
         {
            btnUpdown.currentPage = 0;
         }
      }
      
      public function get isPutOn() : Boolean
      {
         return btnUpdown.currentPage == 1;
      }
      
      public function get isUpgarde() : Boolean
      {
         if(itemVo.level == userVo.level)
         {
            alert(0,"幻兽等级不能超过角色等级");
            return false;
         }
         return true;
      }
      
      public function get isUpgardeMore() : Boolean
      {
         if(itemVo.level == userVo.level)
         {
            alert(0,"幻兽等级不能超过角色等级");
            return false;
         }
         var _loc1_:FairyFeedVo = ItemVoManager.getIns().getConfigVoById(itemVo.level,"FairyFeed") as FairyFeedVo;
         if(_loc1_.consume_count > Unify.spirit)
         {
            alert(0,"灵魂不足");
            return false;
         }
         if(remain == 0)
         {
            alert(0,"次数不足");
            return false;
         }
         return true;
      }
      
      public function get isUpgardeMore2() : Boolean
      {
         if(itemVo.level == userVo.level)
         {
            alert(0,"幻兽等级不能超过角色等级");
            return false;
         }
         var _loc2_:FairyFeedVo = ItemVoManager.getIns().getConfigVoById(propId,"FairyFeed") as FairyFeedVo;
         var _loc1_:Boolean = ConsumeManager.getIns().getConsumeVoById(Number(_loc2_.consume_subType)).hasItem;
         if(_loc1_ == false)
         {
            alert(0,"妖元不足");
            return false;
         }
         return true;
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = param1.currentTarget as DisplayObject;
         if(_loc2_ == btnUpgrade1)
         {
            TipsManager.getIns().showSimple(tips1,_loc2_);
         }
         else
         {
            TipsManager.getIns().showSimple(tips2,_loc2_);
         }
      }
      
      override public function dispose() : void
      {
         btnUpgrade1.removeEventListener("mouseOver",onOver);
         btnUpgrade2.removeEventListener("mouseOver",onOver);
      }
   }
}

