package modules.nineTower.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import localfix.LocalDailyUI;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SweepVo;
   import modules.BasicSweepModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class NineTower1View extends BasicSweepModule
   {
      
      private var items:Array;
      
      private var txtNum:TextField;
      
      private var txtDis:TextField;
      
      private var numRemain:int;
      
      private var datas:Array;
      
      private var tabbar:McTabBar;
      
      private var bg:MovieClip;
      
      private var type:int = 1;
      
      public function NineTower1View()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("nine1Panel");
         this.addChildAt(mainPanel,0);
         super.render();
         bg = this.getMc("bg");
         txtNum = createTextField(114,523,200,25,"left",18,6233605);
         txtDis = createTextField(343,523,340,25,"left",18,6233605);
         update();
         this.setBattleIds(100011);
         this.createItem();
         this.createTabbar();
         this.initSweepBtn();
      }

      override protected function onSweep(event:MouseEvent) : void
      {
         var floor:int = int(event.currentTarget.name.substr(1));
         if(floor < 1 || floor > 9) return;
         var mid:int = tabbar.tabbarIndex == 0 ? 100001 + floor * 10 : 100100 + floor;
         this.newDispatchEvent("event-click",{"id":mid,"type":"sweep"});
      }
      
      private function createTabbar() : void
      {
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         type = tabbar.tabbarIndex == 0 ? 1 : 8;
         this.bg.gotoAndStop(tabbar.tabbarIndex + 1);
         this.updateItem();
         var _loc2_:int = tabbar.tabbarIndex == 0 ? 100011 : 100101;
         this.setBattleIds(_loc2_);
         this.checkSweepOpen();
      }
      
      override protected function checkSweepOpen() : void
      {
         var _loc8_:int = 0;
         var _loc2_:SimpleButton = null;
         var _loc1_:int = 0;
         var _loc4_:SweepVo = null;
         var _loc5_:Boolean = false;
         Unify.hide(sweepBtns);
         var _loc6_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < 18)
         {
            _loc6_.push(battleIds[_loc8_]);
            _loc8_++;
         }
         var _loc3_:int = _loc6_.length / 2;
         var _loc7_:int = tabbar.tabbarIndex * _loc3_;
         _loc8_ = 0;
         while(_loc8_ < sweepBtns.length)
         {
            _loc2_ = sweepBtns[_loc8_];
            if(_loc8_ < _loc3_)
            {
               _loc1_ = int(_loc6_[_loc8_ + _loc7_]);
               _loc4_ = ItemVoManager.getIns().getConfigVoById(_loc1_,"Sweep") as SweepVo;
               _loc5_ = false;
               if(_loc4_)
               {
                  _loc5_ = ItemVoManager.getIns().isPassLevel(_loc4_.openSweepDungeonId);
               }
               _loc2_ && (_loc2_.visible = _loc5_);
            }
            _loc8_++;
         }
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:Item = null;
         items = [];
         _loc3_ = 0;
         while(_loc3_ < 9)
         {
            _loc1_ = _loc3_ + 1;
            _loc2_ = new Item(mainPanel["btn_" + _loc1_]);
            _loc2_.newAddEventListener("event-down",onClick);
            items.push(_loc2_);
            _loc3_++;
         }
      }
      
      private function updateItem() : void
      {
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:Item = null;
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         datas = ItemVoManager.getIns().getDungeonHelpers(type);
         datas = Unify.getExtractArrayByName(datas,"iconId",-1);
         _loc5_ = 0;
         while(_loc5_ < items.length)
         {
            _loc1_ = _loc5_ + 1;
            _loc2_ = items[_loc5_];
            _loc4_ = 0;
            while(_loc4_ < datas.length)
            {
               _loc3_ = datas[_loc4_];
               if(_loc3_.order == _loc1_)
               {
                  _loc2_.setData(_loc3_);
                  break;
               }
               _loc4_++;
            }
            _loc5_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         if(txtNum)
         {
            numRemain = ItemVoManager.getIns().getDungeonHelperNumRemain(type);
            txtNum.text = "今日剩余挑战次数：" + numRemain;
            if(numRemain > 0)
            {
               txtDis.text = ItemVoManager.getIns().getTipsContentById(197);
            }
            else
            {
               txtDis.text = ItemVoManager.getIns().getTipsContentById(198);
            }
         }
      }
      
      public function get freeNum() : int
      {
         return numRemain;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.dispose();
               _loc2_++;
            }
            items.length = 0;
            items = null;
         }
         super.dispose();
      }
   }
}

import com.wdcgame.engine.model.LevelConfigVO;
import com.ywxgame.face.IData;
import com.ywxgame.models.manager.BagModelManager;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import localfix.LocalDailyUI;
import models.vo.module.DungeonHelperVo;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.DisplayObjectTips;
import modules.utils.IconLoad;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData
{
   
   public var mcBtn:McButton;
   
   public var vo:DungeonHelperVo;
   
   private var iconLoad:IconLoad;
   
   private var displayTips:DisplayObjectTips;
   
   private var levelConfigVo:LevelConfigVO;
   
   private var prevIdNames:Array;
   
   public function Item(param1:MovieClip)
   {
      super();
      mcBtn = new McButton();
      mcBtn.buttonmc = param1;
      this.createIconLoad();
      displayTips = new DisplayObjectTips();
   }
   
   private function createIconLoad() : void
   {
      iconLoad = new IconLoad();
      iconLoad.newAddEventListener("complete",onComplete);
      mcBtn.buttonmc.icon.addChild(iconLoad);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:String = null;
      vo = param1 as DungeonHelperVo;
      if(vo.iconId != "-1")
      {
         removeMcBtnEvent(mcBtn);
         addMcBtnEvent(mcBtn);
         _loc2_ = iconLoad.getIconUrl("dungeonHelper/" + vo.iconId);
         iconLoad.load(_loc2_);
         setIconPos();
         displayTips.removeEvent(mcBtn.buttonmc.icon);
         displayTips.addEvent(mcBtn.buttonmc.icon,0,vo.describe);
         checkPrevId();
      }
   }
   
   private function checkPrevId() : void
   {
      var passNum:int;
      var prevIds:Array;
      var i:int;
      var pId:int;
      var mid:int;
      var itemVo:ItemVo;
      var mLev:int;
      var level:int;
      var noOpen:*;
      if(LocalDailyUI.nativeNineState(this))
      {
         return;
      }
      noOpen = function():void
      {
         mcBtn.newRemoveEventListener("event-down",onMoonHandler);
         mcBtn.removeMouseOver();
         mcBtn.removeMouseDown();
         mcBtn.buttonmc.useHandCursor = false;
         imageIsGray(mcBtn.buttonmc.icon,true);
         mcBtn.buttonmc.addEventListener("mouseOver",onTipHandler);
      };
      levelConfigVo = ItemVoManager.getIns().getLevelConfigVo(vo.id);
      prevIdNames = [];
      passNum = 0;
      prevIds = levelConfigVo.prevId.split(";");
      i = 0;
      while(i < prevIds.length)
      {
         pId = int(prevIds[i]);
         if(pId != -1)
         {
            if(ItemVoManager.getIns().isPassLevel(pId))
            {
               passNum = passNum + 1;
            }
            prevIdNames.push(ItemVoManager.getIns().getLevelConfigVo(pId).name);
         }
         i = i + 1;
      }
      mcBtn.buttonmc.useHandCursor = true;
      imageIsGray(mcBtn.buttonmc.icon,false);
      mcBtn.buttonmc.removeEventListener("mouseOver",onTipHandler);
      if(levelConfigVo.prevId != "-1" && passNum != prevIds.length)
      {
         noOpen();
      }
      mid = int(vo.magicweaponId);
      if(mid > 0)
      {
         itemVo = BagModelManager.getIns().getMagicweaponById(mid);
         if(itemVo)
         {
            mLev = int(vo.magicweaponLevel);
            level = itemVo.configVo.order * 10 + itemVo.level;
            if(level < mLev)
            {
               noOpen();
            }
         }
         else
         {
            noOpen();
         }
      }
   }
   
   private function onTipHandler(param1:MouseEvent) : void
   {
      var _loc5_:int = 0;
      var _loc4_:String = null;
      var _loc3_:String = "";
      _loc5_ = 0;
      while(_loc5_ < prevIdNames.length)
      {
         _loc3_ += prevIdNames[_loc5_];
         if(_loc5_ < prevIdNames.length - 1)
         {
            _loc3_ += "、";
         }
         _loc5_++;
      }
      var _loc2_:String = "完成副本：" + _loc3_;
      if(vo.magicweaponId > 0)
      {
         _loc4_ = ItemVoManager.getIns().getPropName(vo.magicweaponId);
         _loc2_ += ",拥有法宝：" + _loc4_ + "并升级到7级";
      }
      TipsManager.getIns().showSimple(_loc2_ + "，后开启\n" + vo.describe,mcBtn.buttonmc);
   }
   
   private function onComplete(param1:MoonEvent) : void
   {
      setIconPos();
   }
   
   private function setIconPos() : void
   {
      iconLoad.x = -iconLoad.width >> 1;
      iconLoad.y = -iconLoad.height >> 1;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-down",vo);
   }
   
   override public function dispose() : void
   {
      if(mcBtn)
      {
         removeMcBtnEvent(mcBtn);
         mcBtn.removeEvent();
         mcBtn.dispose();
         mcBtn = null;
         iconLoad.dispose();
         iconLoad = null;
         displayTips.dispose();
         displayTips = null;
         vo = null;
      }
   }
}
