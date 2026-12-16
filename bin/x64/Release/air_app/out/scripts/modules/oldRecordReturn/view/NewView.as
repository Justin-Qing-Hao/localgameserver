package modules.oldRecordReturn.view
{
   import com.ywxgame.models.manager.OldRecordReturnManager;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class NewView extends BasicView
   {
      
      private var txtCode:TextField;
      
      private var txtTips:TextField;
      
      private var items:Array = [];
      
      public function NewView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("newPanel");
         super.render();
         this.createTitleText(236,96,467,"",884,"center",20);
         txtCode = this.createTextField(364,133,202,30,"left",22,0);
         txtTips = this.createTextField(280,509,375,23);
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = new Item(moduleName);
            _loc1_.setIndex(int(_loc2_ + 1));
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.newAddEventListener("remove",onClick);
            this.addChild(_loc1_);
            this.items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,10,10,104,227);
         txtCode.text = OldRecordReturnManager.getIns().code;
         this.update();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         var _loc1_:int = OldRecordReturnManager.getIns().inviteRewardCnt;
         txtTips.text = Unify.tip(885,_loc1_);
      }
      
      public function removeOldPlayer(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.removeOldPlayer(param1);
            _loc3_++;
         }
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc2_:Item = null;
         var _loc4_:Object = null;
         _loc5_ = 0;
         while(_loc5_ < items.length)
         {
            _loc2_ = items[_loc5_];
            _loc2_.updateData(null);
            _loc5_++;
         }
         _loc5_ = 0;
         for(var _loc3_:String in param1)
         {
            _loc4_ = param1[_loc3_];
            if(_loc4_)
            {
               _loc4_["uid"] = _loc3_;
               _loc2_ = items[_loc5_];
               _loc2_.updateData(_loc4_);
               _loc5_++;
            }
         }
         this.update();
      }
      
      public function get code() : String
      {
         return txtCode.text;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.OldRecordReturnManager;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtNeed:TextField;
   
   private var txtOwn:TextField;
   
   private var txtTime:TextField;
   
   private var txtNum:TextField;
   
   private var btnGet:McButton;
   
   private var btnClose:SimpleButton;
   
   private var data:Object;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("newItem");
      propMessage = createPropBodyMessage(42,36,3,3,5);
      txtName = createTextField(42,10,95,23,"left",16,0);
      txtOwn = createTextField(139,10,107,23,"left");
      txtNeed = createTextField(257,35,88,21,"left",14);
      txtTime = createTextField(86,97,168,23,"center",14,11684901);
      txtNum = createTextField(9,53,23,27,"center",20,16775342,true,6710886);
      btnGet = this.createMcButton("btnGet");
      btnClose = this.addBtnEventByName("btnClose");
      this.updateItem();
   }
   
   public function setIndex(param1:int) : void
   {
      txtNum.text = String(param1);
   }
   
   protected function updateItem() : void
   {
      var _loc4_:int = 0;
      var _loc2_:PropBody = null;
      var _loc1_:Array = OldRecordReturnManager.getIns().returnVo.invite_subType.split(",");
      var _loc3_:Array = OldRecordReturnManager.getIns().returnVo.invite_count.split(",");
      _loc4_ = 0;
      while(_loc4_ < _loc1_.length)
      {
         _loc2_ = propMessage.propBodys[_loc4_];
         _loc2_.addPropByItemVo(new ItemVo(_loc1_[_loc4_],_loc3_[_loc4_]));
         _loc4_++;
      }
      this.addPropBodyEvent(propMessage);
      txtNeed.text = "回归积分:" + OldRecordReturnManager.getIns().returnVo.invitedReturnPoint;
   }
   
   public function updateData(param1:Object) : void
   {
      this.data = param1;
      this.btnClose.visible = param1 != null;
      if(param1)
      {
         txtName.text = param1.name;
         txtOwn.text = "回归积分:" + param1.score;
         btnGet.buttonIsEnabled(true);
         txtTime.text = Unify.tip(890,DateModelManager.getIns().getFullDateTime(param1.time));
         if(param1.reward != 0)
         {
            btnGet.isButtonModel = false;
            btnGet.removeEvent();
            btnGet.gotoStop(4);
         }
      }
      else
      {
         txtOwn.text = "";
         txtTime.text = "";
         txtName.text = Unify.tip(888);
         btnGet.buttonIsEnabled(false);
         btnGet.gotoStop(1);
      }
   }
   
   public function removeOldPlayer(param1:Object) : void
   {
      if(data && data.uid == param1)
      {
         updateData(null);
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(param1.currentTarget.mcname == "btnGet")
      {
         this.newDispatchEvent("event-click",{"uid":data.uid});
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      if(data.reward == 0)
      {
         againSure(889).backFunction = removePlayer;
      }
      else
      {
         removePlayer();
      }
   }
   
   protected function removePlayer() : void
   {
      this.newDispatchEvent("remove",{"uid":data.uid});
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btnClose");
      super.dispose();
   }
}
