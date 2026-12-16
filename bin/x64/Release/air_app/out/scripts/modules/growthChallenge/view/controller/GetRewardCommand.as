package modules.growthChallenge.view.controller
{
   import com.ywxgame.controller.BasicUICommand;
   import com.ywxgame.models.manager.EventManager;
   import com.ywxgame.models.manager.GrowthManager;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import models.vo.module.GrowthChallengeRewardVo;
   import modules.growthChallenge.model.GrowthChallengeProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GetRewardCommand extends BasicUICommand
   {
      
      private var view:ViewItem;
      
      private var proxy:GrowthChallengeProxy;
      
      private var ids:Array = [];
      
      private var type:int = 1;
      
      private var noRewardIsClose:Boolean = true;
      
      public function GetRewardCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         type = int(param1.getBody());
         view = new ViewItem();
         this.addChild(view);
         view.btnClose.addEventListener("click",onClick);
         view.txtNum.visible = type == 1;
         proxy = facade.retrieveProxy("GrowthChallengeProxy") as GrowthChallengeProxy;
         EventManager.on("update task",updateTask);
         setData();
         sendMessage();
      }
      
      private function setData() : void
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc6_:GrowthChallengeRewardVo = null;
         var _loc3_:Boolean = false;
         var _loc2_:Boolean = false;
         if(type == 1)
         {
            _loc5_ = GrowthManager.getIns().currLevel;
            _loc7_ = 1;
            while(_loc7_ <= _loc5_)
            {
               _loc4_ = 1;
               while(_loc4_ <= 2)
               {
                  _loc1_ = _loc4_ * 1000 + _loc7_;
                  _loc6_ = Unify.vo(_loc1_,"GrowthChallengeReward") as GrowthChallengeRewardVo;
                  _loc3_ = GrowthManager.getIns().currLevel >= _loc6_.level;
                  if(_loc3_ && GrowthManager.getIns().getHasMoreWelfare(_loc4_))
                  {
                     _loc2_ = GrowthManager.getIns().getHasReward(_loc1_);
                     if(_loc2_ == false)
                     {
                        ids.push(_loc6_.id);
                     }
                  }
                  _loc4_++;
               }
               _loc7_++;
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
         proxy.sendMessage("scene.activityHandler.getGrowthChallenge",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         view.updateData(param1);
         GrowthManager.getIns().initData(param1);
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
      this.moduleName = "growthChallenge";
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
