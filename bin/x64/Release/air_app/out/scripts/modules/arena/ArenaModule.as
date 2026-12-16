package modules.arena
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ChallengeApplyVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.arena.view.item.MyPanel;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class ArenaModule extends BasicModule
   {
      
      protected var tabbar:McTabBar;
      
      protected var myPanel:MyPanel;
      
      protected var txtNum:TextField;
      
      protected var applyIcon:MovieClip;
      
      public function ArenaModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         Unify.imageGray(mainPanel.getChildAt(0));
         this.addChildAt(mainPanel,0);
         applyIcon = mainPanel["applyIcon"];
         initMyPanel();
         super.render();
         tabbar = getMcTabBar(["btn1","btn2","btn3","btn4"]);
         tabbar.tabbarIndex = 0;
         txtNum = createTextField(411,43,117,12,"center",16,16777164);
         updateApply();
      }
      
      protected function initMyPanel() : void
      {
         myPanel = new MyPanel(mainPanel["myPanel"]);
      }
      
      public function get btnRefresh() : SimpleButton
      {
         return myPanel.getBtn("btnRefresh");
      }
      
      public function get btnGet() : SimpleButton
      {
         return myPanel.getBtn("btnPrevGet");
      }
      
      public function setData(param1:Object) : void
      {
         myPanel.setData(param1);
         if(param1.hasOwnProperty("index"))
         {
            txtNum.text = "第" + param1.index + "届";
         }
         updateReward();
      }
      
      public function updateReward() : void
      {
         if(EveryWeekSetting.getIns().arenaSetting.rewardTime > 0)
         {
            buttonIsGray(btnGet,true);
         }
      }
      
      public function updateMoney(param1:int) : void
      {
         myPanel.updateMoney(param1);
      }
      
      public function updateApply() : void
      {
         var _loc10_:String = null;
         var _loc11_:String = null;
         var _loc13_:Number = NaN;
         var _loc8_:int = this.moduleName == "arena" ? 1 : 2;
         var _loc7_:ChallengeApplyVo = ItemVoManager.getIns().getConfigVoById(_loc8_,"ChallengeApply") as ChallengeApplyVo;
         var _loc9_:Array = _loc7_.applyStartTime.split("-");
         var _loc1_:Array = _loc7_.applyEndTime.split("-");
         var _loc5_:Date = DateModelManager.getIns().getServeDate();
         var _loc12_:int = int(_loc9_[0]);
         var _loc3_:int = int(_loc1_[0]);
         var _loc2_:int = DateModelManager.getIns().weekChange;
         var _loc14_:int = _loc5_.day == 0 ? 7 : _loc5_.day;
         var _loc6_:int = _loc5_.date - _loc14_ + _loc12_;
         var _loc4_:int = _loc5_.date - _loc14_ + _loc3_;
         applyIcon.visible = false;
         if(_loc12_ <= _loc2_ && _loc2_ <= _loc3_)
         {
            _loc10_ = _loc5_.fullYear + "/" + (int(_loc5_.month + 1)) + "/" + _loc6_ + "-" + _loc9_[1];
            _loc11_ = _loc5_.fullYear + "/" + (int(_loc5_.month + 1)) + "/" + _loc4_ + "-" + _loc1_[1];
            if(DateModelManager.getIns().isTimeWithin(_loc10_,_loc11_))
            {
               _loc13_ = this.moduleName == "arena" ? EveryWeekSetting.getIns().applyForArenaTime : EveryWeekSetting.getIns().applyForPetArenaTime;
               if(_loc13_ > 0)
               {
                  applyIcon.visible = false;
               }
               else
               {
                  applyIcon.visible = true;
               }
            }
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         myPanel.getMainPanel().visible = tabbar.tabbarIndex != 3;
         this.newDispatchEvent("change",tabbar.tabbarIndex);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

