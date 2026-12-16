package modules.teacherStudent.view.wantStudent
{
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class CheckStudentView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var array:Array;
      
      public function CheckStudentView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("checkStudentPanel");
         super.render();
         this.onePageNum = 8;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,28,105);
         Unify.hide(items);
      }
      
      public function removeUser(param1:Object) : void
      {
         this.update(param1);
         this.updateViewer(recordPage);
      }
      
      public function update(param1:Object) : void
      {
         array = param1 as Array;
         total = array.length;
         createNumPageBar(total,456,484);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(array[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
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

import flash.display.SimpleButton;
import flash.events.MouseEvent;
import models.proxys.RequestProxy;
import modules.teacherStudent.view.myBasic.BasicItem;
import modules.utils.MenuManager;

class Item extends BasicItem
{
   
   protected var btnSure:SimpleButton;
   
   protected var btnCancel:SimpleButton;
   
   public function Item(param1:String)
   {
      super(param1);
   }
   
   override protected function initialization() : void
   {
      mainPanel = this.addMovieClip("checkStudentItem");
      btnSure = mainPanel.btnSure;
      btnSure.addEventListener("click",this.onClick);
      btnCancel = mainPanel.btnCancel;
      btnCancel.addEventListener("click",this.onClick);
   }
   
   override protected function initText() : void
   {
      txtName = this.createTextField(20,10,97,25,"center",18,16737792);
      txtLevel = this.createTextField(163,10,25,25,"center",18);
      txtPower = this.createTextField(226,10,69,25,"center",18);
      txtSay = this.createTextField(360,10,263,25,"center",18);
      txtSay.selectable = true;
      txtSay.mouseEnabled = true;
      txtSay.addEventListener("click",onClickText);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:Boolean = param1.currentTarget == this.btnSure ? true : false;
      this.newDispatchEvent("event-click",{
         "targetId":uid,
         "isAgree":_loc2_
      });
   }
   
   private function onClickText(param1:MouseEvent) : void
   {
      var e:MouseEvent = param1;
      var message:String = data.uid + "\n" + "拜师宣言" + "\n" + data.name + "\n" + (data.masterDesc || data.prenticeDesc);
      var report:Object = {"message":message};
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
   
   override public function dispose() : void
   {
      if(btnSure)
      {
         btnSure.removeEventListener("click",this.onClick);
         btnSure = null;
         btnCancel.removeEventListener("click",this.onClick);
         btnCancel = null;
         txtSay.removeEventListener("click",onClickText);
      }
      super.dispose();
   }
}
