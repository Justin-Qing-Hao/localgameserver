package modules.systemSet.view
{
   import com.wdcgame.filters.Filter;
   import com.ywxgame.models.manager.SeverStoreManager;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.GameData;
   import models.managers.UserModelManager;
   import models.vo.GameDataSystemData;
   import modules.basic.BasicViewScroll;
   import modules.systemSet.model.SystemVo;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   import org.moon.sun.McTabBar2;
   import org.moon.sun.McTabButton;
   import org.moon.utils.Scale9Image;
   
   public class MoreSetView extends BasicViewScroll
   {
      
      private var tabbarPause:McTabBar;
      
      private var tabbarQuality:McTabBar;
      
      private var tabbarFireworks:McTabBar;
      
      private var tabbarShowNews:McTabBar;
      
      private var tabbarAutoPick:McTabBar;
      
      private var tabbarShowEmoji:McTabBar;
      
      private var xxszbj:Bitmap;
      
      private var tabbarJoin:McTabBar2;
      
      private var btnEjmm:SimpleButton;
      
      public function MoreSetView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc1_:MovieClip = null;
         mainPanel = addMovieClip("moreSet");
         super.render();
         createScroll(600,53,265,476);
         var _loc5_:Class = getClass("xxszbj");
         xxszbj = new Scale9Image(new _loc5_());
         mainPanel.mc.mc.addChild(xxszbj);
         var _loc2_:MovieClip = mainPanel.mc.container;
         addItem(_loc2_);
         _loc2_.x = _loc2_.y = 0;
         tabbarPause = getMcTabBar(["btn1","btn2"],_loc2_.set1);
         tabbarQuality = getMcTabBar(["btn1","btn2","btn3"],_loc2_.set2);
         tabbarFireworks = getMcTabBar(["btn1","btn2"],_loc2_.set3);
         tabbarShowNews = getMcTabBar(["btn1","btn2"],_loc2_.set4);
         tabbarAutoPick = getMcTabBar(["btn1","btn2"],_loc2_.set5);
         if(_loc2_.set6)
         {
            tabbarShowEmoji = getMcTabBar(["btn1","btn2"],_loc2_.set6);
         }
         if(_loc2_.set5.help5)
         {
            _loc2_.set5.help5.addEventListener("mouseOver",onMouseOver);
         }
         btnEjmm = mainPanel.mc.btn_ejmm;
         btnEjmm.y = 545;
         xxszbj.height += 280;
         xxszbj.width += 6;
         mainPanel.mc.y = -5;
         var _loc3_:Array = [_loc2_.set1,_loc2_.set2,_loc2_.set3,_loc2_.set5,_loc2_.set4];
         if(_loc2_.set6)
         {
            _loc3_.push(_loc2_.set6);
         }
         var _loc4_:Boolean = UserModelManager.getIns().getCurretPlayerInfo().pMode == 2;
         if(_loc4_)
         {
            _loc1_ = this.addMovieClip("p2s",0,477,_loc2_);
            _loc1_.btn_help.addEventListener("mouseOver",onMouseOver);
            tabbarJoin = this.getMcTabBar2(["btn1","btn2"],_loc1_);
            tabbarJoin.isMoreSelete = true;
            tabbarJoin.isOneSelect = true;
            if(GameData.playerIsInTown == false)
            {
               _loc1_.filters = [Filter.grayFilter];
               _loc1_.mouseChildren = _loc1_.mouseChildren = false;
            }
            _loc3_.splice(_loc3_.length,0,_loc1_);
         }
         Unify.displayRank(_loc3_,1,0,1);
         setData();
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc3_:DisplayObject = DisplayObject(param1.currentTarget);
         var _loc2_:int = 0;
         if(_loc3_.name == "btn_help")
         {
            _loc2_ = 941;
         }
         else if(_loc3_.name == "help5")
         {
            _loc2_ = 1145;
         }
         TipsManager.getIns().showSimpleById(_loc2_,_loc3_);
      }
      
      protected function getMcTabBar2(param1:Array, param2:MovieClip = null) : McTabBar2
      {
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc3_:McTabButton = null;
         if(param2 == null)
         {
            param2 = mainPanel;
         }
         var _loc5_:McTabBar2 = new McTabBar2();
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param2[param1[_loc6_]];
            _loc3_ = new McTabButton();
            _loc3_.buttonmc = _loc4_;
            _loc5_.addMcItem(_loc3_);
            _loc6_++;
         }
         _loc5_.newAddEventListener("change",onTabbarChange2);
         return _loc5_;
      }
      
      private function setData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:SystemVo = GameDataSystemData.systemData.readSo();
         tabbarPause.tabbarIndex = _loc3_.gamePause;
         tabbarQuality.tabbarIndex = _loc3_.gameQuality - 1;
         tabbarFireworks.tabbarIndex = _loc3_.hideFireWorks;
         tabbarShowNews.tabbarIndex = _loc3_.hideNew;
         tabbarAutoPick.tabbarIndex = 1 - _loc3_.autoPick;
         if(tabbarShowEmoji)
         {
            tabbarShowEmoji.tabbarIndex = _loc3_.hideEmoji;
         }
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc2_ = SeverStoreManager.getIns().getIsJoin();
            if(_loc2_ > 0)
            {
               tabbarJoin.tabbarIndex = _loc2_ - 1;
            }
            _loc1_ = SeverStoreManager.getIns().getTeamSelect();
            if(_loc1_ > 0)
            {
            }
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:McTabBar = param1.currentTarget as McTabBar;
         var _loc2_:Object = _loc3_.tabbarIndex;
         switch(_loc3_)
         {
            case tabbarPause:
               _loc4_ = "SET_PAUSE";
               break;
            case tabbarQuality:
               _loc4_ = "SET_QUALITY";
               break;
            case tabbarFireworks:
               _loc4_ = "SET_FIREWORKS";
               break;
            case tabbarShowNews:
               _loc4_ = "SET_SHOW_NEW";
               break;
            case tabbarAutoPick:
               _loc4_ = "SET_AUTO_PICK";
               break;
            case tabbarShowEmoji:
               _loc4_ = "SET_SHOW_EMOJI";
         }
         this.newDispatchEvent("event-click",_loc2_,_loc4_);
      }
      
      protected function onTabbarChange2(param1:MoonEvent) : void
      {
         var _loc5_:String = null;
         var _loc4_:McTabBar2 = param1.currentTarget as McTabBar2;
         var _loc3_:Object = param1.data + 1;
         var _loc2_:Object = param1.dataType;
         if(_loc4_ == tabbarJoin)
         {
            _loc5_ = "SET_JOIN_BATTLE";
         }
         else
         {
            _loc5_ = "SET_TEAM_SELECT";
         }
         _loc3_ = {
            "pNum":_loc3_,
            "value":_loc2_ == 1
         };
         this.newDispatchEvent("event-click",_loc3_,_loc5_);
      }
      
      override public function dispose() : void
      {
         if(tabbarPause)
         {
            tabbarPause.newRemoveEventListener("change",onTabbarChange);
            tabbarPause.dispose();
            tabbarPause = null;
            tabbarQuality.newRemoveEventListener("change",onTabbarChange);
            tabbarQuality.dispose();
            tabbarQuality = null;
         }
         if(this.xxszbj)
         {
            this.xxszbj.bitmapData.dispose();
            this.xxszbj = null;
         }
         super.dispose();
      }
   }
}

