package modules.union.view.myUnion
{
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.models.vo.union.UnionLogVo;
   import flash.text.TextField;
   import modules.basic.BasicViewNumPageNextPrev;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class UnionLogView extends BasicViewNumPageNextPrev
   {
      
      private var items:Array = [];
      
      private var currentMans:Array;
      
      private var tabbar:McTabBar;
      
      private var message:MessageView;
      
      public function UnionLogView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("unionLog");
         super.render();
         var _loc1_:TextField = createTextField(31,557,170,25,"left",18);
         _loc1_.text = Unify.tip(1065);
         createView();
      }
      
      private function createView() : void
      {
         message = new MessageView(mainPanel["message"]);
         message.newAddEventListener("change",onClick);
         tabbar = getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.dataType,param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar.tabbarIndex == 0)
         {
            message.visible = false;
         }
         else
         {
            message.visible = true;
         }
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override protected function initModuleName() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         listNum = 8;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new Item(moduleName);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.hide(items);
         Unify.displayRank(items,1,0,42,40,145);
      }
      
      public function setData() : void
      {
         if(tabbar.tabbarIndex == 0)
         {
            listNum = 8;
            currentMans = UnionManager.getIns().getLogList();
         }
         else
         {
            listNum = 7;
            currentMans = UnionManager.getIns().getMessageList();
            message.updateMoney();
         }
         showList();
      }
      
      public function updateMessage() : void
      {
         showList();
      }
      
      private function showList() : void
      {
         total = currentMans.length;
         total = Math.ceil(total / listNum);
         if(mcPageBar)
         {
            removeMcPageBar();
         }
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(470,510);
            }
         }
         updateNextPage();
      }
      
      override protected function updateNextPage() : void
      {
         if(mcPageBar)
         {
            current = mcPageBar.currentPage;
            super.updateNextPage();
         }
         updateViewer(current);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:UnionLogVo = null;
         var _loc2_:Item = null;
         param1--;
         var _loc3_:Array = currentMans;
         Unify.hide(items);
         _loc6_ = 0;
         while(_loc6_ < listNum)
         {
            _loc4_ = _loc6_ + param1 * listNum;
            _loc5_ = _loc3_[_loc4_];
            if(_loc4_ < _loc3_.length)
            {
               if(_loc5_.original)
               {
                  _loc2_ = items[_loc6_];
                  _loc2_.newAddEventListener("event-click",onDelete);
                  _loc2_.visible = true;
                  _loc2_.setData(_loc5_);
               }
            }
            _loc6_++;
         }
      }
      
      private function onDelete(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         againSure(590).backFunction = (function():*
         {
            var delay:Function;
            return delay = function():void
            {
               newDispatchEvent(e.type,e.data);
            };
         })();
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onDelete);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.UnionManager;
import com.ywxgame.models.vo.union.UnionLogVo;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.configs.CommonConfig;
import models.proxys.RequestProxy;
import modules.basic.BasicView;
import modules.utils.MenuManager;
import org.moon.TextManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData
{
   
   private var txt:TextField;
   
   private var vo:UnionLogVo;
   
   private var btn:McButton;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      txt = createText(0,860);
      txt.selectable = true;
      txt.mouseEnabled = true;
   }
   
   private function createText(param1:Number, param2:int, param3:uint = 6233605) : TextField
   {
      return createTextField(param1,7,param2,25,"left",16,param3);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as UnionLogVo;
      txt.htmlText = vo.log;
      this.addRemoveBtn();
   }
   
   private function addRemoveBtn() : void
   {
      if(btn == null)
      {
         btn = this.createMcButton(null,null,"btn_sc");
         btn.buttonmc.x = 800;
         btn.buttonmc.y = 4;
      }
      if(vo.type == 4)
      {
         btn.buttonmc.visible = UnionManager.getIns().jobFmzUp;
         txt.addEventListener("click",onClickText);
      }
      else
      {
         txt.removeEventListener("click",onClickText);
         btn.buttonmc.visible = false;
      }
   }
   
   private function onClickText(param1:MouseEvent) : void
   {
      var v:Object;
      var m:String;
      var report:Object;
      var e:MouseEvent = param1;
      var arr:Array = UnionManager.getIns().getMessageList();
      var num:int = arr.indexOf(vo);
      var message:String = vo.uid1 + "\n" + "联盟留言" + "\n" + vo.name1 + "\n" + vo.message + "\n" + vo.time;
      var messages:Array = [];
      var i:int = 0;
      while(i < arr.length)
      {
         v = arr[i];
         m = v.uid1 + "\n" + "联盟留言" + "\n" + v.name1 + "\n" + v.message + "\n" + v.time;
         messages.push(m);
         i = i + 1;
      }
      report = {
         "messages":messages,
         "message":message
      };
      MenuManager.getIns().lookPersonMenu(this,["举报"]);
      MenuManager.getIns().backFunction = (function():*
      {
         var callBack:Function;
         return callBack = function(param1:Object):void
         {
            var _loc2_:RequestProxy = new RequestProxy();
            _loc2_.openModule("reportMessage",{
               "type":2,
               "data":report
            });
         };
      })();
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",vo.original);
   }
   
   override public function dispose() : void
   {
      if(btn)
      {
         this.removeMcBtnEvent(btn);
         btn.dispose();
         btn = null;
      }
      if(txt)
      {
         txt.removeEventListener("click",onClickText);
         txt = null;
         vo = null;
      }
   }
}

class MessageView extends BasicView
{
   
   private var txtInput:TextField;
   
   private var txtMoney:TextField;
   
   private var btn:SimpleButton;
   
   public function MessageView(param1:MovieClip)
   {
      this.mainPanel = param1;
      btn = mainPanel["btnSure"];
      btn.addEventListener("click",onClick);
      super();
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      if(UnionManager.getIns().unionMoney >= CommonConfig.unionLeaveMessage)
      {
         this.newDispatchEvent("change",{"msg":txtInput.text},2);
         txtInput.text = "";
      }
      else
      {
         alert(0,"个人贡献不足");
      }
   }
   
   override protected function initialization() : void
   {
      txtInput = TextManager.createInputTextField(278,11,508,25,"none",16);
      txtInput.maxChars = 30;
      mainPanel.addChild(txtInput);
      txtMoney = createTextField(37,12,160,23,"left");
      mainPanel.addChild(txtMoney);
      var _loc1_:TextField = createTextField(630,97,225,23,"left",18);
      mainPanel.addChild(_loc1_);
      _loc1_.text = "每次留言需要消耗" + CommonConfig.unionLeaveMessage + "点个人贡献";
      updateMoney();
   }
   
   public function updateMoney() : void
   {
      txtMoney.text = "个人贡献：" + UnionManager.getIns().unionMoney;
   }
   
   override public function set visible(param1:Boolean) : void
   {
      this.mainPanel.visible = param1;
   }
   
   override public function get visible() : Boolean
   {
      return this.mainPanel.visible;
   }
   
   override public function dispose() : void
   {
      if(btn)
      {
         btn.removeEventListener("click",onClick);
         btn = null;
         txtInput = null;
      }
   }
}
