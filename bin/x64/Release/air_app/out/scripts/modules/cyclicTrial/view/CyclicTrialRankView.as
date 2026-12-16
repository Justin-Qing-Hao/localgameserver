package modules.cyclicTrial.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.CreateRoleVo;
   import models.vo.module.ItemVoManager;
   import modules.cyclicTrial.model.CyclicTrialProxy;
   import modules.jobRank.view.JobRankListView;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McTabBar;
   
   public class CyclicTrialRankView extends JobRankListView
   {
      
      public static var tabbarType:int = 0;
      
      protected var mcNumberBar:McNumberBar;
      
      protected var tabbar:McTabBar;
      
      public var totalPage:int = 999;
      
      public function CyclicTrialRankView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("rankPanel");
         super.render();
         if(this.renderComplete != null)
         {
            this.renderComplete();
         }
         totalPage = CyclicTrialProxy.help.cyclicTrialNum;
         index = totalPage;
         this.createMcNumberBar();
         this.createTabbar();
      }
      
      override protected function get px() : Number
      {
         return 470;
      }
      
      override protected function get py() : Number
      {
         return 465;
      }
      
      private function createTabbar() : void
      {
         var _loc7_:int = 0;
         var _loc6_:CreateRoleVo = null;
         var _loc4_:MovieClip = null;
         var _loc3_:McButton = null;
         var _loc1_:RoleLoad = null;
         tabbar = new McTabBar();
         var _loc8_:Array = ItemVoManager.getIns().getConfigVosByKey("CreateRole");
         var _loc2_:Array = [];
         var _loc5_:int = int(_loc8_.length);
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc6_ = _loc8_[_loc7_];
            if(_loc6_.isUse == 1)
            {
               _loc4_ = getMovieClip("btnmc");
               _loc3_ = new McButton();
               _loc3_.buttonmc = _loc4_;
               _loc3_.data = _loc6_.id;
               tabbar.addMcItem(_loc3_);
               _loc1_ = new RoleLoad();
               _loc1_.setIdAndName(_loc6_.roleId,"name",0.4);
               _loc1_.x = 9;
               _loc1_.y = 7;
               _loc1_.scaleX = _loc1_.scaleY = 0.9;
               _loc4_.addChild(_loc1_);
               mainPanel.addChild(_loc4_);
               _loc2_.push(_loc4_);
            }
            _loc7_++;
         }
         Unify.displayRank(_loc2_,_loc5_,6,6,125,80);
         tabbar.newAddEventListener("change",onTabbarChange);
         tabbar.tabbarIndex = tabbarType > 0 ? tabbarType : Unify.getRoleFrame(UserModelManager.getIns().playerUserVo1.charId) - 1;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:McButton = tabbar.getMcButtonByIndex(tabbar.tabbarIndex);
         type = Number(_loc2_.data);
         changeJob();
      }
      
      public function changeJob() : void
      {
         Unify.hide(items);
         index = mcNumberBar.currentPage;
         setTypePage({
            "page":1,
            "type":type
         });
      }
      
      protected function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         var _loc2_:TextField = TextManager.createInputTextField(63,3,46,25,"center",18,16777215);
         var _loc1_:MovieClip = mainPanel["numMc"];
         _loc1_.addChild(_loc2_);
         _loc2_.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar.addTextItem(_loc2_);
         mcNumberBar.totalPage = totalPage;
         mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
      }
      
      override protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         listNum = 8;
         _loc2_ = 0;
         while(_loc2_ < listNum)
         {
            _loc1_ = new Item(this,"cyclicTrial");
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,0,127,142);
         Unify.hide(items);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         super.updateViewer(param1);
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setBtnVisible(index == totalPage);
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         if(tabbar)
         {
            tabbarType = tabbar.tabbarIndex;
         }
         super.dispose();
      }
   }
}

import flash.display.Sprite;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.proxys.NewBattleHander;
import modules.cyclicTrial.model.CyclicTrialProxy;
import modules.jobRank.view.RankItem;
import org.moon.TipsManager;

class Item extends RankItem
{
   
   protected var txtScore:TextField;
   
   protected var code:String;
   
   public function Item(param1:Sprite = null, param2:String = null)
   {
      super(param1,param2);
      this.addBtnEventByName("btnReplay");
   }
   
   override protected function initText() : void
   {
      txtRank = createTextField(3,7,50,25,"center",18);
      txtName = createTextField(84,7,138,25,"center",18);
      txtUnion = createTextField(237,7,117,25,"center",18);
      txtFight = createTextField(341,7,117,25,"center",18);
      txtLevel = createTextField(438,7,117,25,"center",18);
      txtScore = createTextField(520,7,117,25,"center",18);
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      code = param1.reportId;
      txtFight.htmlText = TipsManager.selectColor(param1.power,color);
      txtScore.htmlText = TipsManager.selectColor(param1.score,color);
      txtLevel.htmlText = TipsManager.selectColor(CyclicTrialProxy.getLevelName(param1.score),color);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      NewBattleHander.getIns().playVideo(code);
   }
   
   public function setBtnVisible(param1:Boolean) : void
   {
      this.getBtn("btnReplay").visible = param1;
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btnReplay");
      super.dispose();
   }
}
