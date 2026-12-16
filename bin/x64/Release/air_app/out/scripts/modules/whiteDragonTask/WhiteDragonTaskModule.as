package modules.whiteDragonTask
{
   import com.ywxgame.models.manager.TaskManager;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ActivityVo;
   import modules.BasicModule;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import modules.whiteDragonTask.model.WDTProxy;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class WhiteDragonTaskModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var txtMoney:TextField;
      
      private var redPoints:Array = [];
      
      private var titleIcon:IconLoad;
      
      private var btnNames:Array;
      
      public function WhiteDragonTaskModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         txtMoney = this.createTextField(713,76,77,25,"center",18,16770506,true,5386007);
         btnNames = ["btn1","btn2","btn3","btn4"];
         tabbar = this.getMcTabBar(btnNames);
         tabbar.tabbarIndex = 1;
         createBtnText();
         this.createTime();
         this.update();
         this.addTitleIcon();
      }
      
      private function addTitleIcon() : void
      {
         titleIcon = new IconLoad();
         titleIcon.setXY(320,0);
         this.addChild(titleIcon);
         titleIcon.load(titleIcon.getIconUrlByType("whiteDragonTask",WDTProxy.help.titleIcon));
      }
      
      private function createBtnText() : void
      {
         var _loc4_:int = 0;
         var _loc3_:TextField = null;
         var _loc1_:MovieClip = null;
         var _loc2_:Array = WDTProxy.help.titleName;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = this.createTextField(7,10,110,28,"center",20);
            _loc3_.text = _loc2_[_loc4_];
            _loc1_ = mainPanel[btnNames[_loc4_]];
            _loc1_.addChild(_loc3_);
            _loc1_.x -= 122;
            if(_loc4_ == 0)
            {
               _loc1_.visible = false;
            }
            _loc4_++;
         }
      }
      
      private function createTime() : void
      {
         var _loc4_:Number = Number(Unify.player.whiteDragon.expiredTime);
         var _loc3_:ActivityVo = Unify.vo(WDTProxy.help.activityId,"Activity");
         var _loc2_:ActivityVo = new ActivityVo();
         _loc2_.buildFromObject(_loc3_.cloneToObject());
         _loc2_.underTime = DateModelManager.getIns().getFullDatetimeOther(_loc4_);
         var _loc1_:String = Unify.getEndTime(_loc2_);
         this.createTextField(580,544,240,25,"left",17,15980473,true,8200738).text = _loc1_;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:int = tabbar.tabbarIndex;
         this.newDispatchEvent("change",_loc2_);
         var _loc3_:Array = ["moneyBg","btnShop"];
         var _loc4_:Boolean = _loc2_ == 1 || _loc2_ == 2;
         this.hideShows(_loc3_,_loc4_);
         Unify.hideShowNum([txtMoney],_loc4_);
      }
      
      public function update() : void
      {
         txtMoney.text = "" + Unify.getItemNumById(WDTProxy.help.changeId);
         this.updateRed();
      }
      
      private function updateRed() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Sprite = null;
         _loc3_ = 0;
         while(_loc3_ < redPoints.length)
         {
            this.removeChild(redPoints[_loc3_]);
            _loc3_++;
         }
         redPoints = [];
         var _loc2_:Array = [];
         _loc2_.push(WDTProxy.help.isBuffTaskCanReward);
         _loc2_.push(TaskManager.getIns().checkWhite1IsComplete());
         _loc2_.push(TaskManager.getIns().checkWhite2IsComplete());
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_])
            {
               _loc1_ = Unify.redSprite;
               this.addChild(_loc1_);
               _loc1_.x = mainPanel["btn" + (_loc3_ + 1)].x + 12;
               _loc1_.y = mainPanel["btn" + (_loc3_ + 1)].y + 12;
               redPoints.push(_loc1_);
            }
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

