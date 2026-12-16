package modules.resurrection
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.model.ReviveParam;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.BagModelManager;
   import controllers.battle.union.HandUnionBossInfoCmd;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MallVo;
   import modules.ModulesBase;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   
   public class ResurrectionUnionBossView extends ModulesBase
   {
      
      private var _reviveParam:ReviveParam;
      
      private var mc:MovieClip;
      
      private var _time:int;
      
      private var _clicked:Boolean;
      
      private var _buy:ResurrectionUnionBossBuyView;
      
      private var lastDate:Date;
      
      private var isBuying:Boolean;
      
      public function ResurrectionUnionBossView(param1:Vector.<AssetVO>, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0, param5:ReviveParam = null)
      {
         this._reviveParam = param5;
         super(param1,param2,param3,param4);
      }
      
      override protected function drawUI() : void
      {
         var _loc1_:Class = null;
         super.drawUI();
         createMask();
         _loc1_ = _ass.getClass("mc_resurrection") as Class;
         mc = new _loc1_();
         addChild(mc);
         mc.btn_fh.addEventListener("click",onbtn_fhClick);
         mc.btn_exit.addEventListener("click",onbtn_exitClick);
         TextField(mc["txt_time"]).mouseEnabled = false;
         _time = HandUnionBossInfoCmd.ResuretionTotalTime * 1000;
         lastDate = new Date();
         updateTimeTxt(_time);
         setTimeout(updatetime,1000);
      }
      
      private function updatetime() : void
      {
         if(Deleted)
         {
            return;
         }
         var _loc1_:Date = new Date();
         _time -= _loc1_.time - this.lastDate.time;
         this.lastDate = _loc1_;
         updateTimeTxt(_time / 1000);
         HandUnionBossInfoCmd.SetResuretionTotalTime(_time / 1000);
         if(_time < 0)
         {
            toFreeRevive();
            HandUnionBossInfoCmd.SetResuretionTotalTime(30);
         }
         else
         {
            setTimeout(updatetime,1000);
         }
      }
      
      private function updateTimeTxt(param1:int) : void
      {
         mc["txt_time"].text = "" + param1;
      }
      
      private function onbtn_fhClick(param1:MouseEvent) : void
      {
         var _loc6_:MallVo = null;
         var _loc3_:Boolean = false;
         if(_clicked)
         {
            return;
         }
         _clicked = true;
         var _loc2_:Boolean = true;
         var _loc5_:int = 1;
         if(GameFrame.battleModelManager.levelInfo.isP2)
         {
            _loc5_ = 2;
         }
         var _loc4_:int = BagModelManager.getIns().getUseItemNumById(101001001);
         SimpleTextLog.getIns().log2("背包中还魂数=",_loc4_);
         _loc5_ = 1;
         _reviveParam.Type = 2;
         if(_loc4_ < _loc5_)
         {
            _reviveParam.Type = 3;
            _loc6_ = ModelManager.getShopPropItem(101001001);
            _loc3_ = int(_loc6_.consume_count) * _loc5_ > UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
            if(!_loc3_)
            {
               showBuyItem();
               return;
            }
            _loc2_ = false;
         }
         if(_loc2_)
         {
            if(_reviveParam.Type == 2)
            {
               toRevive();
            }
            else if(_reviveParam.Type == 3)
            {
               ApplicationFacade.getInstance().sendNotification("CMD_FAST_BUY_ITEM",{
                  "itemId":101001001,
                  "totalNum":_reviveParam.itemNum,
                  "backFun":onBuyBack,
                  "params":[0]
               });
            }
         }
         else
         {
            _clicked = false;
            CreateComponent.createAutoWarnBar("道具不足!");
         }
      }
      
      private function showBuyItem() : void
      {
         _buy = new ResurrectionUnionBossBuyView();
         addChild(_buy);
         _buy.btns.btn_fh.addEventListener("click",onbtn_buyfhClick);
         _buy.btns.btn_cancel.addEventListener("click",onbtn_buycancelClick);
         _clicked = false;
      }
      
      private function onbtn_buyfhClick(param1:MouseEvent) : void
      {
         if(this.isBuying)
         {
            return;
         }
         this.isBuying = true;
         ApplicationFacade.getInstance().sendNotification("CMD_FAST_BUY_ITEM",{
            "itemId":101001001,
            "totalNum":_reviveParam.itemNum,
            "backFun":onBuyBack,
            "params":[0],
            "errBackFunc":onError
         });
      }
      
      private function onbtn_buycancelClick(param1:MouseEvent) : void
      {
         if(_buy)
         {
            if(_buy.parent && _buy.parent.contains(_buy))
            {
               this.removeChild(_buy);
            }
            _buy.btns.btn_fh.removeEventListener("click",onbtn_buyfhClick);
            _buy.btns.btn_cancel.removeEventListener("click",onbtn_buycancelClick);
            _buy = null;
         }
      }
      
      private function toFreeRevive() : void
      {
         _reviveParam.Type = 4;
         ApplicationFacade.getInstance().sendNotification("CMD_REVIVE_PLAYER",_reviveParam);
         close();
      }
      
      private function close() : void
      {
         onbtn_buycancelClick(null);
         ApplicationFacade.getInstance().removeMediator("ResurrectionUnionBossViewMediator");
      }
      
      private function toRevive() : void
      {
         _reviveParam.backFunc = onReviveComplete;
         ApplicationFacade.getInstance().sendNotification("CMD_REVIVE_PLAYER",_reviveParam);
      }
      
      private function onReviveComplete() : void
      {
         var _loc1_:String = "复活失败";
         if(_reviveParam.error)
         {
            _loc1_ = _reviveParam.error;
         }
         isBuying = false;
         if(_reviveParam.backCode != 200)
         {
            CreateComponent.createAutoWarnBar(_loc1_);
            _time = 30;
            _clicked = false;
         }
         else
         {
            this.close();
            HandUnionBossInfoCmd.SetResuretionTotalTime(30);
         }
      }
      
      private function onBuyBack(param1:*) : void
      {
         SimpleTextLog.getIns().log2("onBuyBack");
         toRevive();
      }
      
      private function onError(param1:Object) : void
      {
         this.lastDate = new Date();
         this._clicked = false;
         this.isBuying = false;
         if(this._time > 0)
         {
            setTimeout(this.updatetime,1000);
         }
      }
      
      private function onbtn_exitClick(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:WarnBar = null;
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isWorldBoss)
         {
            _loc2_ = ItemVoManager.getIns().getTipsContentById(737);
            _loc3_ = CreateComponent.createWarnBar(_loc2_);
            _loc3_.newAddEventListener("sure",this.onWarn);
         }
         else
         {
            this.exit();
         }
      }
      
      private function onWarn(param1:MoonEvent) : void
      {
         if(param1.type == "sure")
         {
            this.exit();
         }
      }
      
      private function exit() : void
      {
         ApplicationFacade.getInstance().removeMediator("ResurrectionUnionBossViewMediator");
         CommandModelManager.exitBattle();
         CommandModelManager.gtoToLastTown();
         ApplicationFacade.getInstance().sendNotification("SHOW_TASK_NAVIGATE",true);
      }
      
      override public function Destroy() : void
      {
         mc.btn_fh.removeEventListener("click",onbtn_fhClick);
         mc.btn_exit.removeEventListener("click",onbtn_exitClick);
         mc = null;
         super.Destroy();
         GameFrame.stage.focus = null;
      }
   }
}

