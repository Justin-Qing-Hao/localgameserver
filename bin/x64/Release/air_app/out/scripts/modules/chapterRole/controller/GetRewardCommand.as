package modules.chapterRole.controller
{
   import com.ywxgame.controller.BasicUICommand;
   import flash.events.MouseEvent;
   import models.managers.ChapterRoleManager;
   import modules.chapterRole.model.CRoleProxy;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class GetRewardCommand extends BasicUICommand
   {
      
      private var view:ViewItem;
      
      private var proxy:CRoleProxy;
      
      private var ids:Array = [];
      
      public function GetRewardCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         view = new ViewItem();
         this.addChild(view);
         view.btnClose.addEventListener("click",onClick);
         proxy = facade.retrieveProxy("CRoleProxy") as CRoleProxy;
         setData();
         sendMessage();
      }
      
      private function setData() : void
      {
         var _loc7_:int = 0;
         var _loc6_:Object = null;
         var _loc1_:int = 0;
         var _loc5_:Boolean = false;
         var _loc4_:Boolean = false;
         ids = [];
         var _loc3_:Array = Unify.vos("ChapterRoleReward");
         var _loc2_:int = int(_loc3_.length);
         _loc7_ = 0;
         while(_loc7_ < _loc2_)
         {
            _loc6_ = _loc3_[_loc7_];
            _loc1_ = ChapterRoleManager.getIns().getStarNum();
            if(_loc1_ >= _loc6_.stars)
            {
               _loc5_ = ChapterRoleManager.getIns().getHasReward(_loc6_.id);
               _loc4_ = ChapterRoleManager.getIns().getHasMoreWelfare(_loc6_.levelType);
               if(_loc4_ && !_loc5_)
               {
                  ids.push(_loc6_.id);
               }
            }
            _loc7_++;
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
         if(view.parent)
         {
            if(ids.length > 0)
            {
               _loc1_ = ids.shift();
               getReward({"id":_loc1_});
            }
         }
      }
      
      public function getReward(param1:Object) : void
      {
         proxy.sendMessage("scene.chapterRoleHandler.getStarReward",getRewardBack,param1);
      }
      
      private function getRewardBack(param1:Object) : void
      {
         view.updateData(param1);
         ChapterRoleManager.getIns().initData(param1);
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
         facade.sendNotification("UPDATE_RED");
         sendMessage();
      }
      
      protected function removeView() : void
      {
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
   
   private var txtNum:TextField;
   
   public function ViewItem()
   {
      this.moduleName = "chapterRole";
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
