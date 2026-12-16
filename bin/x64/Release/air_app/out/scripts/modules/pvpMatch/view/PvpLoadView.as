package modules.pvpMatch.view
{
   import models.GameData;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   
   public class PvpLoadView extends BasicView
   {
      
      private var myItem:Item;
      
      private var hisItem:Item;
      
      private var timeItem:ItemTime;
      
      public function PvpLoadView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("loadPanel");
         super.render();
         myItem = this.createItem("item0");
         hisItem = this.createItem("item1");
         hisItem.setWebmc();
         timeItem = new ItemTime();
         timeItem.setPanelByMc(mainPanel["countdown"]);
      }
      
      public function showTime() : void
      {
         timeItem.start();
      }
      
      private function createItem(param1:String) : Item
      {
         var _loc2_:Item = new Item();
         _loc2_.setPanelByMc(mainPanel[param1]);
         return _loc2_;
      }
      
      public function percent(param1:Object) : void
      {
         var _loc2_:Object = param1[0];
         var _loc3_:Object = param1[1];
         if(_loc2_.name == Unify.userName)
         {
            myItem.percent(_loc2_.percent);
            hisItem.percent(_loc3_.percent);
         }
         else
         {
            myItem.percent(_loc3_.percent);
            hisItem.percent(_loc2_.percent);
         }
      }
      
      public function updateWeb(param1:Object) : void
      {
         if(GameData.uid == param1.uid)
         {
            myItem.updateWeb(param1);
         }
         else
         {
            hisItem.updateWeb(param1);
         }
      }
      
      override public function dispose() : void
      {
         if(myItem)
         {
            myItem.dispose();
            hisItem.dispose();
            timeItem.dispose();
            myItem = null;
            hisItem = null;
            timeItem = null;
         }
         super.dispose();
      }
   }
}

import com.wdcgame.frame.ApplicationFacade;
import com.ywxgame.controller.PingRoomCmd;
import flash.display.MovieClip;
import flash.text.TextField;
import models.constants.Const;
import modules.basic.BasicItem;
import modules.utils.time.ITime;
import modules.utils.time.TimeFactory;

class Item extends BasicItem
{
   
   private var txt:TextField;
   
   private var webmc:MovieClip;
   
   private var loadmc:MovieClip;
   
   public function Item()
   {
      super();
   }
   
   override protected function panelInitComplete() : void
   {
      this.webmc = this.mainPanel["webmc"];
      this.loadmc = this.mainPanel["loadmc"];
      this.loadmc.gotoAndStop(1);
      this.webmc.gotoAndStop(2);
      txt = this.createTextField(116,3,37,24,"center",14,16777215);
      this.addItem(txt);
   }
   
   public function percent(param1:int) : void
   {
      param1 = isNaN(param1) ? 1 : param1;
      this.txt.text = param1 + "%";
      this.loadmc.gotoAndStop(param1);
   }
   
   public function updateWeb(param1:Object) : void
   {
      PingRoomCmd.setWeb(webmc,param1);
   }
   
   public function setWebmc() : void
   {
      webmc.x = 184;
   }
}

class ItemTime extends BasicItem
{
   
   private var txt:TextField;
   
   private var count:int = 91;
   
   private var time:ITime;
   
   private var timeName:String = "ItemTime";
   
   public function ItemTime()
   {
      super();
   }
   
   override protected function panelInitComplete() : void
   {
      txt = this.createTextField(-24,-20,40,40,"center",30,16777215);
      mainPanel.addChild(txt);
   }
   
   public function start() : void
   {
      TimeFactory.getIns().removeTime(timeName);
      time = TimeFactory.getIns().createTime(timeName);
      time.setTimeStart(count);
      time.setBackFunction(backFunction);
      time.showNum = 1;
   }
   
   private function backFunction(param1:Object) : void
   {
      txt.text = param1.show;
      if(param1.value == 0)
      {
         alert(0,"加载超时");
         ApplicationFacade.getInstance().sendNotification("CLOSE_MODULE");
         ApplicationFacade.getInstance().sendNotification(Const.NF_LOAD_TIME_OUT);
      }
   }
   
   public function set isShow(param1:Boolean) : void
   {
      this.mainPanel.visible = param1;
   }
   
   override public function dispose() : void
   {
      TimeFactory.getIns().removeTime(timeName);
      super.dispose();
   }
}
