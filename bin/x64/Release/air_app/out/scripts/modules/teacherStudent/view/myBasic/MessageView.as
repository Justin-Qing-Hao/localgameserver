package modules.teacherStudent.view.myBasic
{
   import com.ywxgame.models.manager.TSManager;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   
   public class MessageView extends BasicView
   {
      
      private var txtMessage:TextField;
      
      private var items:Array = [];
      
      private var array:Array = [];
      
      protected var txtNum:TextField;
      
      public function MessageView(param1:int)
      {
         super(param1);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("messagePanel");
         super.render();
         this.txtMessage = TextManager.createInputTextField(136,524,555,25,"none",18,8870704);
         this.txtMessage.maxChars = 24;
         this.addChild(this.txtMessage);
         this.addBtnEventByName("btnSend");
         txtNum = this.createTextField(693,116,207,25,"right",18);
         this.initItem();
         this.update();
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         proxy.message({
            "type":type,
            "desc":txtMessage.text
         });
         txtMessage.text = "";
      }
      
      protected function initItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         listNum = 7;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new Item(moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.type = type;
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.hide(items);
         Unify.displayRank(items,1,0,0,26,148);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         array[_loc2_.i] = null;
         proxy.removeMessage(_loc2_);
      }
      
      override public function update() : void
      {
         if(this.parent)
         {
            this.setData();
            txtNum.text = "今日可留言免费次数：" + TSManager.getIns().helpVo.remainMessageNum;
         }
      }
      
      private function setData() : void
      {
         array = type == 0 ? TSManager.getIns().myTeacherMessages : TSManager.getIns().myStudentMessages;
         total = array.length;
         total = Math.ceil(total / listNum);
         if(mcPageBar)
         {
            removeMcPageBar();
         }
         if(mcPageBar == null)
         {
            if(total > 1)
            {
               mcPageBar = createPageBar(470,473);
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
         var _loc5_:Object = null;
         var _loc2_:Item = null;
         param1--;
         var _loc3_:Array = array;
         Unify.hide(items);
         _loc6_ = 0;
         while(_loc6_ < listNum)
         {
            _loc4_ = _loc6_ + param1 * listNum;
            _loc5_ = _loc3_[_loc4_];
            if(_loc4_ < _loc3_.length)
            {
               _loc2_ = items[_loc6_];
               _loc2_.visible = true;
               _loc2_.setData(_loc5_);
               _loc2_.vos = _loc3_;
               _loc2_.index = _loc4_;
            }
            _loc6_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.removeBtnEventByName("btnSend");
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items = null;
      }
   }
}

import flash.events.MouseEvent;
import models.managers.DateModelManager;
import models.proxys.RequestProxy;
import modules.teacherStudent.view.myBasic.BasicItem;
import modules.utils.MenuManager;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicItem
{
   
   public var index:int;
   
   private var _type:int = 0;
   
   private var data:Object;
   
   public var vos:Array;
   
   public function Item(param1:String)
   {
      super(param1);
   }
   
   override protected function initialization() : void
   {
      mainPanel = this.addMovieClip("messageItem");
   }
   
   override protected function initText() : void
   {
      txtName = this.createTextField(12,10,500,25,"left",18);
      txtName.selectable = true;
      txtName.mouseEnabled = true;
      txtName.addEventListener("click",onClickText);
   }
   
   override public function setData(param1:Object) : void
   {
      var _loc4_:Array = null;
      var _loc5_:Number = NaN;
      var _loc7_:String = null;
      var _loc3_:String = null;
      var _loc2_:String = null;
      var _loc8_:String = null;
      var _loc6_:String = null;
      this.data = param1;
      if(param1)
      {
         _loc4_ = String(param1).split(" ");
         _loc5_ = Number(_loc4_[0]);
         _loc7_ = Unify.getSimpleString(_loc4_[1]);
         _loc3_ = _loc4_[2];
         _loc2_ = _loc4_[3];
         _loc8_ = _loc7_ + "：" + _loc3_;
         _loc6_ = DateModelManager.getIns().getFullDateTimeHz(_loc5_);
         _loc6_ = _loc6_.split("年")[1];
         txtName.htmlText = TipsManager.black(_loc6_) + "  " + TipsManager.common(_loc8_);
         _type == 0 ? this.hide("btn") : this.show("btn");
      }
      else
      {
         this.clearData();
      }
   }
   
   private function onClickText(param1:MouseEvent) : void
   {
      var m:String;
      var report:Object;
      var e:MouseEvent = param1;
      var datas:Array = String(data).split(" ");
      var message:String = (datas[3] || datas[1]) + "\n" + "师徒留言" + "\n" + datas[1] + "\n" + datas[2] + "\n" + datas[0];
      var messages:Array = [];
      var i:int = 0;
      while(i < vos.length)
      {
         datas = vos[i].split(" ");
         m = (datas[3] || datas[1]) + "\n" + "师徒留言" + "\n" + datas[1] + "\n" + datas[2] + "\n" + datas[0];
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
   
   protected function clearData() : void
   {
      txtName.text = "";
      this.hide("btn");
   }
   
   public function set type(param1:int) : void
   {
      _type = param1;
      if(param1 == 0)
      {
         this.clearData();
      }
      else
      {
         this.addBtnEventByName("btn");
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{
         "i":index,
         "val":data
      });
      this.clearData();
   }
   
   override public function dispose() : void
   {
      txtName && txtName.removeEventListener("click",onClickText);
      this.removeBtnEventByName("btn");
   }
}
