package modules.teacherStudent.view.wantTeacher
{
   import com.ywxgame.models.manager.TSManager;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.event.MoonEvent;
   
   public class RecommendView extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var txtNum:TextField;
      
      protected var remain:int;
      
      protected var txtTime:TextField;
      
      protected var onePageNum:int = 9;
      
      public function RecommendView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("recommendPanel");
         super.render();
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
         txtNum = this.createTextField(722,550,188,25,"left",18,16776960,true,10040064);
         this.updateNum();
         txtTime = this.createTextField(540,540,27,27,"center",18,16777215);
      }
      
      public function update(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc4_:Array = param1 as Array;
         Unify.hide(items);
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            if(_loc3_ < onePageNum)
            {
               _loc2_ = items[_loc3_];
               _loc2_.visible = true;
               _loc2_.setData(_loc4_[_loc3_]);
            }
            _loc3_++;
         }
         this.updateBtn();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function updateNum() : void
      {
         this.remain = TSManager.getIns().helpVo.remainSelectTeacherNum;
         this.txtNum.text = "今日剩余拜师次数：" + this.remain;
      }
      
      public function updateBtn() : void
      {
         var btn:SimpleButton;
         var time:ITime;
         var onTime:*;
         if(txtTime)
         {
            txtTime.text = "";
            btn = this.getBtn("btnChange");
            time = TimeFactory.getIns().getContentTime("TSProxy-getRecommend");
            if(time && time.time > 0)
            {
               onTime = function(param1:Object):void
               {
                  txtTime.text = "" + param1.value;
                  if(param1.value == 0)
                  {
                     txtTime.text = "";
                     buttonIsGray(btn,false);
                  }
               };
               txtTime.text = "" + time.time;
               this.buttonIsGray(btn,true);
               time.setBackFunction(onTime);
               time.start();
            }
         }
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
   
   protected var btnTeacher:SimpleButton;
   
   public function Item(param1:String)
   {
      super(param1);
   }
   
   override protected function initialization() : void
   {
      mainPanel = this.addMovieClip("recommendItem");
      btnTeacher = mainPanel.btnTeacher;
      btnTeacher.addEventListener("click",this.onClick);
   }
   
   override protected function initText() : void
   {
      super.initText();
      txtSay.selectable = true;
      txtSay.mouseEnabled = true;
      txtSay.addEventListener("click",onClickText);
   }
   
   private function onClickText(param1:MouseEvent) : void
   {
      var e:MouseEvent = param1;
      var message:String = data.uid + "\n" + "收徒宣言" + "\n" + data.name + "\n" + (data.masterDesc || data.prenticeDesc);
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
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"targetId":uid});
      this.buttonIsGray(btnTeacher,true);
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      this.buttonIsGray(btnTeacher,false);
   }
   
   override public function dispose() : void
   {
      if(btnTeacher)
      {
         btnTeacher.removeEventListener("click",this.onClick);
         btnTeacher = null;
         txtSay.removeEventListener("click",onClickText);
      }
      super.dispose();
   }
}
