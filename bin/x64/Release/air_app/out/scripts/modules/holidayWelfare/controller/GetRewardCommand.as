package modules.holidayWelfare.controller
{
   import com.ywxgame.controller.BasicUICommand;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.HWManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import localfix.LocalHolidayUI;
   import models.vo.module.HolidayWelfareTaskVo;
   import models.vo.module.HolidayWelfareVo;
   import modules.holidayWelfare.model.HWProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GetRewardCommand extends BasicUICommand
   {
      
      private var view:ViewItem;
      
      private var proxy:HWProxy;
      
      private var ids:Array = [];
      
      private var type:int = 1;
      
      private var noRewardIsClose:Boolean = true;
      
      public function GetRewardCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(LocalHolidayUI.bulk(int(param1.getBody())))
         {
            return;
         }
         type = int(param1.getBody());
         view = new ViewItem();
         this.addChild(view);
         view.btnClose.addEventListener("click",onClick);
         view.txtNum.visible = type == 1;
         proxy = facade.retrieveProxy("HWProxy") as HWProxy;
         EventManager.on("update task",updateTask);
         setData();
         sendMessage();
      }
      
      private function setData() : void
      {
         var _loc7_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc9_:HolidayWelfareVo = null;
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:HolidayWelfareTaskVo = null;
         var _loc8_:TaskDataVo = null;
         if(type == 1)
         {
            _loc7_ = HWManager.getIns().currLevel;
            _loc10_ = 1;
            while(_loc10_ <= _loc7_)
            {
               _loc6_ = 1;
               while(_loc6_ <= 2)
               {
                  _loc1_ = _loc6_ * 1000 + _loc10_;
                  _loc9_ = Unify.vo(_loc1_,"HolidayWelfare") as HolidayWelfareVo;
                  if(_loc9_.subType != "-1")
                  {
                     if(HWManager.getIns().getHasMoreWelfare(_loc6_))
                     {
                        _loc2_ = HWManager.getIns().getHasReward(_loc1_);
                        if(_loc2_ == false)
                        {
                           ids.push(_loc9_.id);
                        }
                     }
                  }
                  _loc6_++;
               }
               _loc10_++;
            }
         }
         else if(type == 2)
         {
            _loc3_ = HWManager.getIns().openNum;
            _loc6_ = 0;
            while(_loc6_ < _loc3_)
            {
               _loc4_ = HWManager.getIns().getInitTask(_loc6_);
               _loc10_ = 0;
               while(_loc10_ < _loc4_.length)
               {
                  _loc1_ = int(_loc4_[_loc10_]);
                  _loc5_ = HWManager.getIns().getHolidayWelfareTaskVo(_loc1_);
                  if(_loc5_)
                  {
                     _loc8_ = TaskManager.getIns().getHolidaysData(_loc5_.id);
                     if(_loc8_)
                     {
                        if(_loc8_.status == 2)
                        {
                           ids.push(_loc8_.id);
                        }
                     }
                  }
                  _loc10_++;
               }
               _loc6_++;
            }
         }
         view.totalPage = ids.length;
         if(noRewardIsClose && ids.length == 0)
         {
            view.alert(667);
            this.removeView();
         }
      }
      
      protected function sendMessage() : void
      {
         var _loc1_:int = 0;
         if(view.parent)
         {
            if(ids.length > 0)
            {
               _loc1_ = ids.shift();
               if(type == 1)
               {
                  getReward({"id":_loc1_});
               }
               else
               {
                  proxy.isShowItem = false;
                  proxy.commit({"qId":_loc1_});
               }
            }
         }
      }
      
      protected function updateTask(param1:Object) : void
      {
         var data:Object = param1;
         view.updateData(data);
         sendMessage();
         if(ids.length == 0)
         {
            setTimeout(function():void
            {
               if(view.parent)
               {
                  noRewardIsClose = false;
                  setData();
                  sendMessage();
               }
            },200);
         }
      }
      
      public function getReward(param1:Object) : void
      {
         proxy.sendMessage("scene.activityHandler.getHolidayWelfare",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         view.updateData(param1);
         HWManager.getIns().initData(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
         sendMessage();
      }
      
      protected function removeView() : void
      {
         EventManager.off("update task",updateTask);
         view.removeFromParent(true);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.removeView();
      }
   }
}

import flash.display.SimpleButton;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import modules.basic.BasicViewScroll;
import modules.utils.prop.ItemType;

class ViewItem extends BasicViewScroll
{
   
   public var btnClose:SimpleButton;
   
   private var index:int = 1;
   
   public var totalPage:int = 1;
   
   public var remain:int = 1;
   
   public var txtNum:TextField;
   
   public function ViewItem()
   {
      this.moduleName = "holidayWelfare";
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = this.addMovieClip("getRewardPanel");
      btnClose = this.getBtn("btn_close");
      createScroll(646,160,357,265);
      mainPanel.addChild(container);
      mainPanel.addChild(scrollBar);
      scrollBar.isAutoBottom = true;
      txtNum = createTextField(280,445,187,25,"left");
      mainPanel.addChild(txtNum);
   }
   
   public function removeData() : void
   {
      index = 1;
      remain = 1;
      container.removeChildren();
   }
   
   public function updateData(param1:Object) : void
   {
      var _loc2_:Array = null;
      var _loc4_:TextField = null;
      var _loc5_:int = 0;
      var _loc3_:Object = null;
      if(param1.hasOwnProperty("give"))
      {
         _loc2_ = param1.give;
         _loc4_ = createTextField(0,0,10,10,"left",16);
         _loc4_.text = "第" + index + "次领取获得:";
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_];
            if(ItemType.isSeven(_loc3_.type))
            {
               _loc3_.id = _loc3_.subType;
               _loc4_.appendText(ItemVoManager.getIns().getPropName(_loc3_.id) + "X" + _loc3_.count);
            }
            else if(_loc3_.type == "coin")
            {
               _loc4_.appendText(ItemType.getMoneyName(_loc3_.subType) + ":" + _loc3_.count);
            }
            _loc5_++;
         }
         addItem(_loc4_);
         _loc4_.y = _loc4_.height * (index - 1);
      }
      remain = int(totalPage - index);
      txtNum.text = "剩余领取次数：" + remain;
      index = Number(index) + 1;
   }
}
