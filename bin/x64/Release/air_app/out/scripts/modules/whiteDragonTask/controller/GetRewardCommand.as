package modules.whiteDragonTask.controller
{
   import com.ywxgame.controller.BasicUICommand;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import modules.utils.Unify;
   import modules.whiteDragonTask.model.WDTProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GetRewardCommand extends BasicUICommand
   {
      
      private var view:ViewItem;
      
      private var proxy:WDTProxy;
      
      private var tabLabel:int;
      
      private var ids:Array = [];
      
      public function GetRewardCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         view = new ViewItem();
         this.addChild(view);
         tabLabel = Number(param1.getBody());
         view.btnClose.addEventListener("click",onClick);
         proxy = facade.retrieveProxy("WDTProxy") as WDTProxy;
         proxy.commitCallBack = commitBack;
         proxy.isShowItem = false;
         setData();
         sendMessage();
      }
      
      private function setData() : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc1_:TaskDataVo = null;
         var _loc3_:Array = Unify.vos("WhiteDragonTask");
         Unify.arraySortByParam(_loc3_,"order");
         var _loc2_:int = int(_loc3_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = _loc3_[_loc5_];
            if(tabLabel == _loc4_.tabLabel)
            {
               _loc1_ = TaskManager.getIns().getWhiteDragonTask1(_loc4_.id);
               if(!_loc1_)
               {
                  _loc1_ = TaskManager.getIns().getWhiteDragonTask2(_loc4_.id);
               }
               if(_loc1_)
               {
                  if(_loc1_.isCanGetReward)
                  {
                     ids.push(_loc1_.id);
                  }
               }
            }
            _loc5_++;
         }
         view.totalPage = ids.length;
         if(ids.length == 0)
         {
            view.alert(667);
            this.removeView();
         }
      }
      
      protected function sendMessage() : void
      {
         var _loc1_:int = 0;
         if(view && view.parent)
         {
            if(ids.length > 0)
            {
               _loc1_ = ids.shift();
               getReward({"qId":_loc1_});
            }
         }
      }
      
      public function getReward(param1:Object) : void
      {
         proxy.commit(param1);
      }
      
      private function commitBack(param1:Object) : void
      {
         view.updateData(param1);
         setTimeout(sendMessage,200);
      }
      
      protected function removeView() : void
      {
         proxy.isShowItem = true;
         view.removeFromParent(true);
         proxy.commitCallBack = null;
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
   
   private var txtNum:TextField;
   
   public function ViewItem()
   {
      this.moduleName = "whiteDragonTask";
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
         _loc4_ = createtTitleTextMultiline(0,0,350,20,"",0,16);
         _loc4_.text = "第" + index + "次领取获得:";
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc5_];
            if(ItemType.isSeven(_loc3_.type))
            {
               _loc3_.id = _loc3_.subType;
               _loc4_.appendText(ItemVoManager.getIns().getPropName(_loc3_.id) + "X" + _loc3_.count + "\n                        ");
            }
            else if(_loc3_.type == "coin")
            {
               _loc4_.appendText(ItemType.getMoneyName(_loc3_.subType) + ":" + _loc3_.count);
            }
            _loc5_++;
         }
         if(_loc2_.length > 1)
         {
            _loc4_.height += _loc2_.length * 20;
         }
         addItem(_loc4_);
         _loc4_.y = _loc4_.height * (index - 1);
      }
      remain = int(totalPage - index);
      txtNum.text = "剩余领取次数：" + remain;
      index = Number(index) + 1;
   }
}
