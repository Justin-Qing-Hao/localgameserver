package modules.union.view.myUnion
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.UnionManager;
   import com.ywxgame.utils.StringFilter;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.module.UnionFunctionVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.ScrollBar;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class UnionInfoView extends BasicView
   {
      
      private var btns:Array = [];
      
      private var txtInfo:TextField;
      
      private var txtNotice:TextField;
      
      private var scrollBar:ScrollBar;
      
      private var recommendIcon:MovieClip;
      
      private var effects:Array = [];
      
      public function UnionInfoView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("unionInfo");
         super.render();
         btns.push(mainPanel["btn_introduce"],mainPanel["btn_dissolve"],mainPanel["btn_unfreeze"],mainPanel["btn_recommend"],mainPanel["btn_exit"]);
         btns.push(mainPanel["btn_rename"],mainPanel["btn_notice"]);
         btns.push(mainPanel["btn_report"]);
         mainPanel["btn_report"].y = mainPanel["btn_notice"].y;
         txtInfo = TextManager.createTextMultiline(33,151,299,350,18,6233605,false,0,12);
         txtNotice = TextManager.createInputTextMultiline(355,150,530,120,18);
         txtNotice.maxChars = 200;
         this.addChild(txtInfo);
         this.addChild(txtNotice);
         createTitleText(713,286,96,"限200字以内",0,"left",16,16748350);
         checkUnionFunction();
         initEffect();
         updateEffet();
         createScroll();
         createIcon();
      }
      
      private function createIcon() : void
      {
         recommendIcon = mainPanel["recommendIcon"];
         recommendIcon.visible = UnionManager.getIns().myUnionInfo.hasRecommendTime;
         recommendIcon.addEventListener("mouseOver",onOver);
      }
      
      protected function onOver(param1:MouseEvent) : void
      {
         var _loc2_:String = UnionManager.getIns().myUnionInfo.getRecommendTime(2);
         TipsManager.getIns().showSimple(_loc2_,recommendIcon);
      }
      
      private function createScroll() : void
      {
         scrollBar = CreateComponent.createScroll(null,888,150,530,120,txtNotice);
         scrollBar.x = 888;
         scrollBar.y = 148;
         this.addChild(scrollBar);
      }
      
      private function checkUnionFunction() : void
      {
         var _loc3_:int = 0;
         var _loc2_:UnionFunctionVo = null;
         var _loc1_:Array = ItemVoManager.getIns().getConfigVosByKey("UnionFunction");
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(mainPanel[_loc2_.name])
            {
               mainPanel[_loc2_.name].visible = false;
               if(UnionManager.getIns().unionLevel >= _loc2_.unionLevel)
               {
                  mainPanel[_loc2_.name].visible = true;
               }
            }
            _loc3_++;
         }
      }
      
      private function initEffect() : void
      {
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:SimpleButton = null;
         var _loc3_:Array = ["btn_devote","btn_unionBoss","btn_unionWar"];
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = this.addMovieClip("star_effect");
            setNoMouseEvent(_loc2_);
            _loc1_ = this.getBtn(_loc3_[_loc4_]);
            _loc2_.x = _loc1_.x - 27;
            _loc2_.y = _loc1_.y;
            effects.push(_loc2_);
            _loc4_++;
         }
      }
      
      public function updateEffet() : void
      {
         var _loc1_:MovieClip = effects[0];
         Unify.hide(_loc1_);
         if(!UnionManager.getIns().leagueDevote.hasOwnProperty(1))
         {
            Unify.show(_loc1_);
         }
         _loc1_ = effects[1];
         Unify.hide(_loc1_);
         if(UnionManager.getIns().myUnionInfo.bossCopyBeginTime > 0)
         {
            if(EveryWeekSetting.getIns().leagueBossCopyCnt == 0)
            {
               Unify.show(_loc1_);
            }
         }
         if(UnionManager.getIns().myUnionInfo.bossCopyStatus == 0)
         {
            Unify.show(_loc1_);
         }
         _loc1_ = effects[2];
         Unify.hide(_loc1_);
         if(UnionManager.getIns().unionWarRed)
         {
            Unify.show(_loc1_);
         }
      }
      
      public function setData() : void
      {
         var _loc3_:int = 0;
         var _loc1_:DisplayObject = null;
         switch(UnionManager.getIns().myUnionInfo.job)
         {
            case 0:
               setButton([{"v":true},{"v":false},{"v":false},{"v":true},{"v":false},{"v":true},{"v":true},{"v":false}]);
               break;
            case 1:
               setButton([{"v":true},{"v":false},{"v":false},{"v":true},{"v":true},{"v":false},{"v":true},{"v":false}]);
               break;
            default:
               setButton([{"v":false},{"v":false},{"v":false},{"v":true},{"v":true},{"v":false},{"v":false},{"v":true}]);
         }
         txtInfo.text = "联盟名称：" + UnionManager.getIns().myUnionInfo.name + "\n";
         txtInfo.text += "联盟id：" + UnionManager.getIns().myUnionInfo.id + "\n";
         txtInfo.text += "盟主名称：" + Unify.getSimpleString(UnionManager.getIns().myUnionInfo.leaderName) + "\n";
         txtInfo.text += "联盟阵营：" + UnionManager.getIns().myUnionInfo.campName + "\n";
         txtInfo.text += "联盟排名：" + UnionManager.getIns().myUnionInfo.rankName + "\n";
         txtInfo.text += "联盟等级：" + UnionManager.getIns().myUnionInfo.level + checkMaxLevel + "\n";
         txtInfo.text += "联盟资金：" + UnionManager.getIns().myUnionInfo.moneyProgress + "\n";
         txtInfo.text += "联盟消耗：" + UnionManager.getIns().myUnionInfo.comsume + "\n";
         txtInfo.text += "联盟人数：" + UnionManager.getIns().myUnionInfo.manProgress + "\n";
         notice.text = StringFilter.filterChatContent(UnionManager.getIns().myUnionInfo.announcement);
         if(UnionManager.getIns().myUnionInfo.status == 1)
         {
            if(UnionManager.getIns().myUnionInfo.job == 0)
            {
               mainPanel["btn_unfreeze"].visible = true;
            }
         }
         var _loc2_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < 5)
         {
            _loc1_ = btns[_loc3_];
            if(_loc1_.visible)
            {
               _loc2_.push(_loc1_);
            }
            _loc3_++;
         }
         Unify.displayRank(_loc2_,2,15,10,87,456);
      }
      
      private function get checkMaxLevel() : String
      {
         return UnionManager.getIns().myUnionInfo.level == CommonConfig.unionLevelMax ? "（当前版本已满级）" : "";
      }
      
      private function setButton(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:SimpleButton = null;
         var _loc3_:Object = null;
         _loc4_ = 0;
         while(_loc4_ < btns.length)
         {
            _loc2_ = btns[_loc4_];
            _loc3_ = param1[_loc4_];
            if(_loc3_.hasOwnProperty("x"))
            {
               _loc2_.x = _loc3_.x;
               _loc2_.y = _loc3_.y;
            }
            _loc2_.visible = _loc3_.v;
            _loc4_++;
         }
      }
      
      public function get notice() : TextField
      {
         return txtNotice;
      }
      
      override public function dispose() : void
      {
         if(scrollBar)
         {
            scrollBar.removeFromParent(true);
            scrollBar = null;
         }
         if(recommendIcon)
         {
            recommendIcon.removeEventListener("mouseOver",onOver);
            recommendIcon = null;
         }
         super.dispose();
      }
   }
}

