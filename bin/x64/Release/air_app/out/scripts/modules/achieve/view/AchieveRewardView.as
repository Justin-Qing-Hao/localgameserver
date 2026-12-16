package modules.achieve.view
{
   import models.managers.UserModelManager;
   import modules.basic.BasicViewScroll;
   import modules.utils.CreateComponent;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class AchieveRewardView extends BasicViewScroll
   {
      
      private var items:Array = [];
      
      protected var fightPower:NumberCom;
      
      public function AchieveRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.mainPanel = this.addMovieClip("rewardPanel");
         super.render();
         createScroll(771,140,624,350);
         fightPower = CreateComponent.getFightNumber(542,507,this.mainPanel);
         setData();
         updateMoney();
      }
      
      private function setData() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         var _loc2_:Array = Unify.vos("AchievementReward");
         Unify.arraySortByParam(_loc2_,"order");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.setData(_loc2_[_loc3_]);
            _loc1_.y = (_loc1_.height + 5) * _loc3_;
            items.push(_loc1_);
            addItem(_loc1_);
            _loc3_++;
         }
         this.createMoveMask(300);
      }
      
      public function updateItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
         updateMoney();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function updateMoney() : void
      {
         fightPower.number = UserModelManager.getIns().getCurretPlayerInfo().achievementPoints;
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import localachievement.AchievementBridge;
import models.managers.UserModelManager;
import models.vo.module.AchievementRewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.prop.PropBody;

class Item extends BasicView
{
   
   private var txtProgress:TextField;
   
   private var txtNumber:TextField;
   
   private var vo:AchievementRewardVo;
   
   private var iconLoad:IconLoad;
   
   public var canGetReward:Boolean;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      this.initView();
   }
   
   public function initView() : void
   {
      mainPanel = addMovieClipAt("rewardItem");
      txtProgress = this.createTextField(131,34,150,23,"left",20,16756224,true,6497024);
      this.addBtnEventByName("btnRreward");
      propMessage = this.createPropBodyMessage(400,13,3,3);
      this.mainPanel["getIcon"].x = this.mainPanel["btnRreward"].x = 510;
      iconLoad = new IconLoad();
      iconLoad.x = 30;
      iconLoad.y = 9;
      mainPanel.addChild(iconLoad);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc5_:int = 0;
      var _loc2_:PropBody = null;
      vo = param1 as AchievementRewardVo;
      txtProgress.text = vo.describe;
      iconLoad.load(iconLoad.getIconUrlByType("achievement",vo.icon));
      this.removePropBodyAll(propMessage);
      var _loc4_:Array = vo.subType.split(",");
      var _loc3_:Array = vo.count.split(",");
      propMessage.setCenterRank(_loc4_.length);
      _loc5_ = 0;
      while(_loc5_ < _loc4_.length)
      {
         _loc2_ = propMessage.propBodys[_loc5_];
         _loc2_.visible = true;
         _loc2_.addPropByItemVo(new ItemVo(_loc4_[_loc5_],_loc3_[_loc5_]));
         _loc5_++;
      }
      this.addPropBodyEvent(propMessage);
      this.update();
      AchievementBridge.tierText(this.txtProgress,param1);
   }
   
   public function update() : void
   {
      canGetReward = false;
      var _loc3_:Object = UserModelManager.getIns().getCurretPlayerInfo().achieveReward;
      var _loc2_:Number = Number(UserModelManager.getIns().getCurretPlayerInfo().achievementPoints || 0);
      var _loc1_:Boolean = Boolean(_loc3_[vo.id]);
      if(_loc1_)
      {
         this.show("getIcon");
         this.hide("btnRreward");
      }
      else
      {
         canGetReward = _loc2_ >= vo.achievementPoints;
         this.hide("getIcon");
         this.show("btnRreward");
         this.buttonIsGray(this.getBtn("btnRreward"),!canGetReward);
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"id":vo.id});
   }
   
   override public function dispose() : void
   {
      txtProgress = null;
      txtNumber = null;
      this.removeBtnEventByName("btnRreward");
      super.dispose();
   }
}
