package modules.morePresonPk
{
   import com.ywxgame.models.manager.MPPManager;
   import models.GameData;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.morePresonPk.model.MPPProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MorePresonPkModule extends BasicModule
   {
      
      private var items:Array;
      
      private var lists:Array;
      
      public function MorePresonPkModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.createItem();
         this.update();
         help = new BasicHelp(this.mainPanel);
         help.setHelpTipId(724);
         if(GameData.uid == 1001)
         {
            this.getBtn("btn_help").addEventListener("click",function(param1:*):void
            {
               var _loc2_:MPPProxy = new MPPProxy();
               _loc2_.createRoom({});
            });
         }
         this.hide("btnAutoJoin");
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            this.addChild(_loc1_);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,9,5,139,55);
      }
      
      public function update() : void
      {
         var _loc2_:Object = MPPManager.getIns().list;
         lists = [];
         for(var _loc1_:String in _loc2_)
         {
            lists.push(_loc2_[_loc1_]);
         }
         createNumPageBar(lists.length,516,555);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            if(_loc3_ < lists.length)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(lists[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicHelp;
import modules.basic.BasicView;

class Item extends BasicView
{
   
   private var txtRoomHost:TextField;
   
   private var txtRoomName:TextField;
   
   private var txtRoomCount:TextField;
   
   private var data:Object;
   
   private var iconLock:MovieClip;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("lobbyItem");
      txtRoomHost = this.createTextField(159,15,151,23,"left");
      txtRoomName = this.createTextField(159,50,98,23,"left",16,0);
      txtRoomCount = this.createTextField(181,88,30,23,"left",16);
      iconLock = this.getMc("iconLock");
      this.addBtnEventByName("btn");
      help = new BasicHelp(this.mainPanel);
      help.tip.addDisplayEvent("iconLock",0,"需要输入密码");
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{
         "roomId":roomId,
         "lock":data.lock
      });
   }
   
   public function setData(param1:Object) : void
   {
      if(param1 && param1.players)
      {
         if(param1.players.length > 0)
         {
            this.data = param1;
            this.txtRoomHost.text = "房主：" + param1.players[0].name;
            this.txtRoomName.text = "房间：" + roomSimpleId;
            this.txtRoomCount.text = param1.players.length + "/4";
            this.iconLock.visible = !!param1.lock;
         }
      }
   }
   
   public function get roomSimpleId() : String
   {
      var _loc1_:String = this.data.roomId;
      var _loc2_:Array = _loc1_.split("$");
      return _loc2_[0] + "00" + int(_loc2_[1]);
   }
   
   public function get roomId() : String
   {
      return this.data.roomId;
   }
   
   override public function dispose() : void
   {
      this.data = null;
      this.removeBtnEventByName("btn");
      super.dispose();
   }
}
