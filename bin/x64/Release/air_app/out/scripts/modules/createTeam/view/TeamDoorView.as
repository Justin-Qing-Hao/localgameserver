package modules.createTeam.view
{
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.DungeonTreasureShareVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicHelp;
   import modules.basic.BasicViewNumPage;
   import modules.createTeam.model.CreateTeamProxy;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class TeamDoorView extends BasicViewNumPage implements IUpdate
   {
      
      private var tabbar:McTabBar;
      
      private var levels:Array;
      
      private var items:Array;
      
      private var onePageNum:int = 8;
      
      private var passOpen:Bitmap;
      
      private var teamPanel:MovieClip;
      
      private var teamNumPanel:MovieClip;
      
      private var txtNightmare:TextField;
      
      private var txtTip:TextField;
      
      private var txtNum:TextField;
      
      public var numNightmare:int;
      
      public var isNightmare:Boolean;
      
      public function TeamDoorView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("teamDoor");
         teamPanel = mainPanel["teamPanel"];
         teamPanel.visible = false;
         teamNumPanel = mainPanel["teamNumPanel"];
         help = new BasicHelp(teamNumPanel);
         help.setHelpTipId(1167);
         super.render();
         setTeamPanel();
         createItem();
         updateItem();
      }
      
      private function setTeamPanel() : void
      {
         txtNightmare = createTextField(0,3,170,25,"left",18);
         teamPanel.addChild(txtNightmare);
         teamPanel.btnBuy.addEventListener("click",onSendMessage2);
         teamPanel.btnAll.addEventListener("click",onSendMessage2);
         txtTip = this.createTitleText(200,3,200,"",1035,"left");
         teamPanel.addChild(txtTip);
         txtNum = this.createTitleText(508,10,168,"",0,"right");
         teamNumPanel.addChild(txtNum);
         updateTeamNum();
         if(UnionManager.getIns().myUnionId == "")
         {
            teamPanel.btnAll.visible = false;
         }
      }
      
      private function updateTeamNum() : void
      {
         if(teamNumPanel.visible)
         {
            txtNum.text = Unify.tip(1166,EveryDaySetting.getIns().eliteSweep);
         }
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(moduleName,this);
            _loc1_.newAddEventListener("event-click",onSendMessage);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,4,7,10,145,68);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      private function onSendMessage2(param1:MouseEvent) : void
      {
         var _loc4_:DungeonTreasureShareVo = null;
         var _loc2_:ITime = null;
         var _loc3_:String = null;
         if(param1.currentTarget == teamPanel.btnBuy)
         {
            _loc4_ = Unify.vo(1400200,"DungeonTreasureShare");
            this.newDispatchEvent("event-click",{
               "id":_loc4_.id,
               "money":_loc4_.purchaseTicket,
               "type":"BTN_BUY"
            });
         }
         else
         {
            _loc2_ = TimeFactory.getIns().createTime("SHOW_ALL");
            if(_loc2_.time == 0)
            {
               _loc2_.setTimeStart(5);
               this.newDispatchEvent("event-click",{
                  "id":-1,
                  "money":0,
                  "type":"SHOW_ALL"
               });
            }
            else
            {
               _loc3_ = ItemVoManager.getIns().getTipIdAndReplace(249,"num",String(_loc2_.time));
               alert(0,_loc3_);
            }
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         updateItem();
      }
      
      public function updateDifficulty(param1:Object) : void
      {
         if(param1 == 1)
         {
            isNightmare = true;
         }
         else
         {
            isNightmare = false;
         }
         if(teamPanel)
         {
            teamPanel.visible = isNightmare;
         }
         if(teamNumPanel)
         {
            teamNumPanel.visible = !isNightmare;
         }
         checkNightmareNum();
         updateItem();
      }
      
      public function checkNightmareNum() : void
      {
         var _loc1_:DungeonTreasureShareVo = null;
         if(isNightmare)
         {
            _loc1_ = Unify.vo(1400200,"DungeonTreasureShare");
            numNightmare = CreateTeamProxy.nightmareCount;
            txtNightmare.text = "今日可挑战次数：" + numNightmare;
            txtTip.visible = numNightmare == 0;
         }
      }
      
      public function updateItem() : void
      {
         levels = CreateTeamProxy.getLevels();
         createNumPageBar(levels.length,524,550);
      }
      
      public function updateItemById() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(isNightmare)
         {
            checkNightmareNum();
         }
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            if(_loc1_.visible)
            {
               _loc1_.updateItem();
            }
            _loc2_++;
         }
         updateTeamNum();
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Item = null;
         if(items == null)
         {
            return;
         }
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = _loc4_ + param1 * onePageNum;
            if(_loc2_ < levels.length)
            {
               _loc3_ = items[_loc4_];
               _loc3_.visible = true;
               _loc3_.setData(levels[_loc2_]);
            }
            _loc4_++;
         }
         if(passOpen)
         {
            this.removeChild(passOpen);
            passOpen = null;
         }
         if(levels.length == 0)
         {
            passOpen = getBitmap("passOpen");
            this.addChild(passOpen);
            passOpen.x = 263;
            passOpen.y = 263;
            teamPanel.btnAll.visible = false;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.currentTarget;
      }
      
      public function get isAutoAdd() : Boolean
      {
         return false;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         super.dispose();
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = items[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onSendMessage);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items.length = 0;
            items = null;
         }
         if(teamPanel)
         {
            teamPanel.btnBuy.removeEventListener("click",onSendMessage2);
            teamPanel.btnAll.removeEventListener("click",onSendMessage2);
         }
      }
   }
}

import com.wdcgame.engine.model.LevelConfigVO;
import com.wdcgame.engine.model.LevelRecordVO;
import com.ywxgame.face.IData;
import com.ywxgame.face.IUpdate;
import com.ywxgame.models.manager.UnionManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.SweepVo;
import modules.basic.BasicView;
import modules.createTeam.view.TeamDoorView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import modules.utils.time.ITime;
import modules.utils.time.TimeFactory;
import viewers.component.LevelTip;

class Item extends BasicView implements IData, IUpdate
{
   
   private var container:MovieClip;
   
   private var btnBuy:SimpleButton;
   
   private var btnCreate:SimpleButton;
   
   private var btnAdd:SimpleButton;
   
   private var btnFight:SimpleButton;
   
   private var btnSweep:SimpleButton;
   
   private var star:MovieClip;
   
   private var levConfig:LevelConfigVO;
   
   private var txtName:TextField;
   
   private var txtNum:TextField;
   
   private var numBg:MovieClip;
   
   private var iconLoad:IconLoad;
   
   private var teamDoorView:TeamDoorView;
   
   public function Item(param1:String, param2:TeamDoorView)
   {
      this.moduleName = param1;
      this.teamDoorView = param2;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("itemDoor");
      container = mainPanel["container"];
      btnBuy = mainPanel["btnBuy"];
      btnCreate = mainPanel["btnCreate"];
      btnAdd = mainPanel["btnAdd"];
      btnFight = mainPanel["btnFight"];
      btnSweep = mainPanel["btnSweep"];
      star = mainPanel["star"];
      numBg = mainPanel["numBg"];
      container.stop();
      star.stop();
      txtName = createTextField(43,155,104,23,"center",16);
      txtNum = createTextField(132,52,22,23,"center",18);
      btnBuy.addEventListener("click",onClick);
      btnCreate.addEventListener("click",onClick);
      btnAdd.addEventListener("click",onClick);
      btnFight.addEventListener("click",onClick);
      btnSweep.addEventListener("click",onClick);
      iconLoad = new IconLoad();
      container.container.addChild(iconLoad);
      container.addEventListener("mouseOver",onBtnOverClick);
   }
   
   protected function onBtnOverClick(param1:MouseEvent) : void
   {
      var _loc2_:int = int(levConfig.id);
      LevelTip.ShowTip(_loc2_,container);
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:ITime = null;
      var _loc3_:String = null;
      if(teamDoorView.isNightmare)
      {
      }
      switch(param1.currentTarget)
      {
         case btnBuy:
            this.newDispatchEvent("event-click",{
               "id":levConfig.id,
               "money":levConfig.consume_count,
               "type":"BTN_BUY"
            });
            break;
         case btnCreate:
            this.newDispatchEvent("event-click",{
               "id":levConfig.id,
               "type":"BTN_CREATE"
            });
            break;
         case btnAdd:
            _loc2_ = TimeFactory.getIns().createTime("BTN_ADD");
            if(_loc2_.time == 0)
            {
               _loc2_.setTimeStart(5);
               this.newDispatchEvent("event-click",{
                  "id":levConfig.id,
                  "type":"BTN_ADD"
               });
            }
            else
            {
               _loc3_ = ItemVoManager.getIns().getTipIdAndReplace(249,"num",String(_loc2_.time));
               alert(0,_loc3_);
            }
            break;
         case btnFight:
            this.newDispatchEvent("event-click",{
               "id":levConfig.id,
               "type":"BTN_FIGHT"
            });
            break;
         case btnSweep:
            this.addCover(1);
            this.newDispatchEvent("event-click",{
               "id":levConfig.id,
               "type":"BTN_SWEEP"
            });
      }
   }
   
   public function setData(param1:Object) : void
   {
      levConfig = param1 as LevelConfigVO;
      container.gotoAndStop(levConfig.difficult);
      txtName.text = levConfig.name;
      updateItem();
      iconLoad.load(iconLoad.getIconUrl("boss/" + levConfig.icon),30,30);
      if(teamDoorView.isNightmare)
      {
         Unify.hide(numBg,txtNum);
      }
      else
      {
         Unify.show(numBg,txtNum);
      }
      checkSweepOpen();
   }
   
   private function checkSweepOpen() : void
   {
      var _loc1_:SweepVo = ItemVoManager.getIns().getConfigVoById(levConfig.id,"Sweep") as SweepVo;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         _loc2_ = ItemVoManager.getIns().isPassLevel(_loc1_.openSweepDungeonId);
         if(_loc1_.type == 4)
         {
            btnSweep.y = 120;
         }
         else
         {
            btnSweep.y = 185;
         }
      }
      btnSweep.visible = _loc2_;
   }
   
   public function updateItem() : void
   {
      Unify.show(btnBuy,btnCreate,btnAdd,btnFight);
      Unify.hide(btnCreate,btnAdd);
      var _loc1_:LevelRecordVO = ItemVoManager.getIns().getLevelRecordById(levConfig.id);
      star.gotoAndStop(_loc1_.star + 1);
      txtNum.text = String(_loc1_.dailyCountMax - _loc1_.dailyCount);
      if(teamDoorView.isNightmare)
      {
         Unify.hide(btnBuy);
      }
      else if(_loc1_ == null)
      {
         Unify.hide(btnBuy);
      }
      else if(_loc1_.dailyCount < levConfig.dailyCountMax)
      {
         Unify.hide(btnBuy);
      }
      else
      {
         Unify.hide(btnCreate,btnAdd,btnFight);
      }
      if(levConfig.difficult == 1 || UnionManager.getIns().myUnionId == "")
      {
         Unify.hide(btnCreate,btnAdd);
      }
      else if(UnionManager.getIns().openFunctionById(4))
      {
         Unify.hide(btnFight);
      }
      else
      {
         Unify.hide(btnCreate,btnAdd);
      }
   }
   
   public function get id() : int
   {
      return levConfig == null ? -1 : levConfig.id;
   }
   
   override public function dispose() : void
   {
      btnBuy.removeEventListener("click",onClick);
      btnCreate.removeEventListener("click",onClick);
      btnAdd.removeEventListener("click",onClick);
      btnFight.removeEventListener("click",onClick);
      btnSweep.removeEventListener("click",onClick);
   }
}
