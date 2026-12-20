package controllers.item
{
   import com.ywxgame.controller.BasicUICommand;
   import com.ywxgame.models.manager.EveryDaySetting;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BuyBattleCountCmd extends BasicUICommand
   {
      
      private var id:String;
      
      private var view:ViewPanel;
      
      private var buyCallBack:Function;
      
      private var data:Object;
      
      public function BuyBattleCountCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_BUY_BATTLE_COUNT";
         data = param1.getBody();
         id = data.dungeonId;
         buyCallBack = data.cb;
         view = new ViewPanel(data);
         view.newAddEventListener("event-click",onSend);
         this.addChild(view);
      }
      
      public function onSend(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         if(data.route)
         {
            _loc2_ = {"buyNum":param1.data};
            if(data.route == "scene.copyHandler.copyBuyCount")
            {
               _loc2_.dungeonId = int(id);
            }
            this.sendMessage(data.route,buyCallBack,_loc2_);
         }
         else
         {
            _loc2_ = {
               "num":param1.data,
               "id":id
            };
            this.sendMessage("scene.copyHandler.buyDungeonTreasureCnt",backFunction,_loc2_);
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         this.updateSaveData(param1);
         EveryDaySetting.getIns().initData(param1);
         facade.sendNotification("UPDATE_ITEM");
         if(Boolean(buyCallBack))
         {
            buyCallBack(id);
         }
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import org.moon.event.MoonEvent;
import org.moon.sun.McNumberBar;

class ViewPanel extends BasicView
{
   
   private var txt:TextField;
   
   private var mcNumberBar:McNumberBar;
   
   private var count:int = 1;
   
   private var data:Object;
   
   public function ViewPanel(param1:Object)
   {
      super();
      this.data = param1;
      this.mainPanel = MaterialManager.getIns().getMovieClip("buyBattleCount");
      this.addChild(this.mainPanel);
      txt = this.createTextField(220,252,518,28,"center",20);
      this.updateTxt();
      this.addBtnEventAll();
      this.createMcNumberBar();
   }
   
   private function createMcNumberBar() : void
   {
      mcNumberBar = new McNumberBar();
      mcNumberBar.createMaterialSkin();
      this.addChild(mcNumberBar);
      mcNumberBar.move(392,304);
      mcNumberBar.newAddEventListener("change",onChange);
      mcNumberBar.maxValue = 4;
      mcNumberBar.totalPage = 1000;
   }
   
   private function onChange(param1:MoonEvent) : void
   {
      count = int(param1.data);
      updateTxt();
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget.name == "btnSure")
      {
         this.newDispatchEvent("event-click",count);
      }
      this.removeFromParent(true);
   }
   
   private function updateTxt() : void
   {
      var _loc2_:int = count * this.data.money;
      var _loc1_:String = this.data.dungeonName;
      txt.htmlText = Unify.tip(1205,[_loc2_,count,_loc1_]);
   }
}
