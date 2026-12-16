package modules.treeKing.view
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.net.AssetManager;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import localfix.LocalDailyUI;
   import models.managers.UserModelManager;
   import models.vo.module.DungeonHelperVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.BasicSweepModule;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class TKCommonView extends BasicSweepModule
   {
      
      private var tabbar:McTabBar;
      
      private var txtNum:TextField;
      
      private var numRemain:int;
      
      private var datas:Array;
      
      private var totalBtn:int = 4;
      
      private var totalProp:int = 3;
      
      private var btnFight:McMoreButton;
      
      private var helpVo:DungeonHelperVo;
      
      public function TKCommonView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("commonPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         btnFight = createMcMoreButton("btnFight");
         txtNum = createTextField(286,443,370,25,"center",18,16776960,true);
         this.propMessage = createPropBodyMessage(391,476,totalProp,totalProp,5);
         this.createItem();
         this.update();
         this.setBattleIds(700101);
         this.initSweepBtn();
         LocalDailyUI.decorateNative(this,"treeKingCommon");
      }
      
      private function createItem() : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         datas = ItemVoManager.getIns().getDungeonHelpers(4);
         datas = Unify.getExtractArrayByName(datas,"iconId",-1);
         _loc4_ = 1;
         while(_loc4_ <= totalBtn)
         {
            _loc2_ = "btn" + _loc4_;
            _loc1_.push(_loc2_);
            mainPanel[_loc2_].visible = false;
            mainPanel["effect" + _loc4_].visible = false;
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < datas.length)
         {
            _loc3_ = _loc4_ + 1;
            mainPanel["btn" + _loc3_].visible = true;
            loadIcon(datas[_loc4_],mainPanel["btn" + _loc3_]);
            mainPanel["effect" + _loc3_].visible = true;
            _loc4_++;
         }
         tabbar = getMcTabBar(_loc1_);
         tabbar.tabbarIndex = 0;
      }
      
      protected function loadIcon(param1:Object, param2:MovieClip) : void
      {
         var _loc6_:DungeonHelperVo = param1 as DungeonHelperVo;
         var _loc5_:MovieClip = param2.container;
         var _loc3_:IconLoad = new IconLoad();
         var _loc4_:String = _loc3_.getIconUrlByType("treeKing",_loc6_.iconId);
         _loc3_.load(_loc4_);
         AssetManager.getIns().addBattleByUrl(_loc4_);
         _loc5_.addChild(_loc3_);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc3_:int = tabbar.tabbarIndex;
         helpVo = datas[_loc3_];
         var _loc2_:Vector.<Number> = helpVo.showItem;
         Unify.hide(propMessage.array);
         removePropBodyAll(propMessage);
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = new ItemVo(_loc2_[_loc5_],0);
            propMessage.propBodys[_loc5_].addPropByItemVo(_loc4_);
            propMessage.propBodys[_loc5_].visible = true;
            _loc5_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      public function update() : void
      {
         var _loc1_:String = null;
         numRemain = ItemVoManager.getIns().getDungeonHelperNumRemain(4);
         txtNum.text = "今日剩余挑战次数：" + numRemain;
         if(numRemain <= 0)
         {
            _loc1_ = ItemVoManager.getIns().getLevelConfigVo(helpVo.shareDailyDungeonId[0]).consume_count;
            txtNum.text = ItemVoManager.getIns().getTipIdAndReplace(323,"num",_loc1_);
            btnFight.currentPage = 1;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc3_:int = BagModelManager.getIns().feathers.hasEmptyNum;
         if(UserModelManager.getIns().playerUserVo1.equipments.wing == null)
         {
            if(_loc3_ < 4)
            {
               alert(326);
               return;
            }
         }
         var _loc2_:LevelConfigVO = ItemVoManager.getIns().getLevelConfigVo(helpVo.id);
         if(LocalDailyUI.nativeTreeClick(_loc2_.id))
         {
            return;
         }
         if(_loc2_.prevId !== "-1")
         {
            if(ItemVoManager.getIns().isPassLevel(int(_loc2_.prevId)) == false)
            {
               _loc2_ = ItemVoManager.getIns().getLevelConfigVo(int(_loc2_.prevId));
               alert(0,"需要通关" + _loc2_.name + "才可进入挑战");
               return;
            }
            if(userVo.level < _loc2_.needLevel)
            {
               alert(0,"等级需要达到" + _loc2_.needLevel + "级才可进入挑战");
               return;
            }
         }
         this.newDispatchEvent("event-down",helpVo);
      }
      
      public function get freeNum() : int
      {
         return numRemain;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

