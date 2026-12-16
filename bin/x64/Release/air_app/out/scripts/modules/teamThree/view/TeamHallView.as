package modules.teamThree.view
{
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.ywxgame.face.IData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   import org.moon.basic.BasicButton;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class TeamHallView extends BasicViewNumPage implements IData
   {
      
      private var items:Array;
      
      private var onePageNum:int = 8;
      
      private var lists:Array;
      
      private var _dungeonId:int;
      
      private var tabbar:McTabBar;
      
      protected var txtTime:TextField;
      
      protected var timeName:String = "TeamHallView";
      
      protected var leftMask:Sprite;
      
      protected var tabbarTop:McTabBar;
      
      protected var array:Array = [];
      
      protected var leftCon:Sprite;
      
      protected var leftConMask:Sprite;
      
      public function TeamHallView()
      {
         super();
      }
      
      override protected function initModuleName() : void
      {
         var _loc6_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:Boolean = false;
         var _loc3_:MovieClip = null;
         var _loc5_:TextField = null;
         leftCon = new Sprite();
         leftCon.y = 45;
         leftConMask = BasicUI.getRect(122,475,0,3,45);
         this.addChild(leftCon);
         leftCon.mask = leftConMask;
         var _loc7_:Object = Unify.vo(1400100,"DungeonTreasureShare");
         var _loc4_:Vector.<Number> = _loc7_.shareDailyDungeonId;
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc6_];
            _loc7_ = ItemVoManager.getIns().getLevelConfigVo(_loc1_);
            if(_loc7_.isTeamThree())
            {
               _loc2_ = UserModelManager.getIns().getCanEnterLevel(_loc7_ as LevelConfigVO,true);
               if(_loc2_)
               {
                  _loc3_ = this.getMovieClip("tabbarItem");
                  _loc3_.name = String(_loc1_);
                  _loc5_ = this.createTextField(18,12,90,25,"center",18,16777215);
                  _loc5_.text = _loc7_.name;
                  _loc3_.addChild(_loc5_);
                  leftCon.addChild(_loc3_);
                  array.push(_loc3_);
               }
            }
            _loc6_++;
         }
         leftMask = BasicUI.getRect(200,1000,0,0,0,0);
         Unify.displayRank(array,1,10,10,3,0);
         tabbar = getMcTabBar(array);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("teamHall",0);
         super.render();
         txtTime = this.createTextField(865,15,20,23,"center",16,16777215);
         createItem();
         var _loc2_:SimpleButton = this.getBtn("btn_autoAdd");
         var _loc1_:SimpleButton = this.getBtn("btnFind");
         _loc1_.x = _loc2_.x;
         _loc2_.visible = false;
         tabbarTop = getMcTabBar(["btnTop1","btnTop2"]);
         tabbarTop.tabbarIndex = 0;
         tabbarTop.setVisible(array.length > 8);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(moduleName);
            _loc1_.newAddEventListener("event-click",onSendMessage);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,10,5,140,55);
         Unify.hide(items);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:String = null;
         if(param1.currentTarget == tabbarTop)
         {
            leftCon.y = tabbarTop.tabbarIndex == 0 ? 45 : -443;
         }
         else
         {
            this.removeTimeFunction();
            _loc2_ = tabbar.getMcButtonByIndex(tabbar.tabbarIndex).mcname;
            this.newDispatchEvent("change",_loc2_);
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.currentTarget;
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         this.removeTimeFunction();
         super.removeFromParent(param1);
      }
      
      protected function removeTimeFunction() : void
      {
         TimeFactory.getIns().removeTime(timeName);
      }
      
      public function updateBtn() : void
      {
         var btns:Vector.<BasicButton>;
         var i:int;
         var mcbtn:McButton;
         var onTime:* = function(param1:Object):void
         {
            if(param1.value == 0)
            {
               removeChild(leftMask);
            }
         };
         var time:ITime = TimeFactory.getIns().createTime(timeName,"down");
         time.time = 2;
         time.setBackFunction(onTime);
         time.start();
         addChild(leftMask);
         btns = tabbar.getButtons();
         i = 0;
         while(i < btns.length)
         {
            mcbtn = btns[i] as McButton;
            if(mcbtn.mcname == String(dungeonId))
            {
               tabbar.setTabbarIndexNoEvent(i);
               tabbarTop.tabbarIndex = i < 8 ? 0 : 1;
               break;
            }
            i = i + 1;
         }
      }
      
      public function setData(param1:Object) : void
      {
         this.updateBtn();
         if(param1)
         {
            lists = param1 as Array;
            Unify.hide(items);
            if(lists.length > 0)
            {
               updateViewer(0);
            }
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = _loc4_ + param1 * onePageNum;
            if(_loc2_ < lists.length)
            {
               _loc3_ = items[_loc4_];
               _loc3_.visible = true;
               _loc3_.setData(lists[_loc2_]);
            }
            _loc4_++;
         }
      }
      
      public function set dungeonId(param1:int) : void
      {
         _dungeonId = param1;
      }
      
      public function get dungeonId() : int
      {
         return _dungeonId;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.wdcgame.engine.managers.LevelModelManager;
import com.wdcgame.engine.model.LevelConfigVO;
import com.wdcgame.engine.model.LevelRecordVO;
import com.ywxgame.face.IData;
import com.ywxgame.models.manager.EveryDaySetting;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import modules.basic.BasicHelp;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.TextManager;
import viewers.component.LevelTip;

class Item extends BasicView implements IData
{
   
   private var container:MovieClip;
   
   private var btnAdd:SimpleButton;
   
   private var mans:MovieClip;
   
   private var vo:LevelConfigVO;
   
   private var txtName:TextField;
   
   private var txtMan:TextField;
   
   private var txtMult:TextField;
   
   private var roomId:String;
   
   private var dungeonId:int;
   
   private var iconLoad:IconLoad;
   
   private var iconLock:MovieClip;
   
   private var data:Object;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("itemHall");
      container = mainPanel["container"];
      btnAdd = mainPanel["btnAdd"];
      mans = mainPanel["mans"];
      iconLock = mainPanel["iconLock"];
      container.stop();
      mans.stop();
      txtName = createTextField(37,92,104,23,"center",16,5251584);
      txtMan = createTextField(181,88,30,23,"left",16,6233605);
      txtMult = TextManager.createTextMultiline(160,13,240,70,16,6233605);
      this.addChild(txtMult);
      btnAdd.addEventListener("click",onClick);
      iconLoad = new IconLoad();
      container.container.addChild(iconLoad);
      container.addEventListener("mouseOver",onBtnOverClick);
      help = new BasicHelp(mainPanel);
      help.displayEvent("iconLock",0,"需要输入密码");
   }
   
   protected function onBtnOverClick(param1:MouseEvent) : void
   {
      var _loc2_:int = 0;
      if(vo)
      {
         _loc2_ = int(vo.id);
         LevelTip.ShowTip(_loc2_,container);
      }
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc4_:String = null;
      var _loc3_:Boolean = false;
      var _loc2_:Number = NaN;
      var _loc5_:Object = param1.currentTarget;
      if(btnAdd === _loc5_)
      {
         _loc4_ = "BTN_ADD";
         _loc3_ = Boolean(this.iconLock.visible);
         _loc2_ = Number(data.fightPower || 0);
         this.newDispatchEvent("event-click",{
            "roomId":roomId,
            "type":_loc4_,
            "lock":_loc3_,
            "fightPower":_loc2_
         });
      }
   }
   
   public function setData(param1:Object) : void
   {
      this.data = param1;
      vo = ItemVoManager.getIns().getLevelConfigVo(param1.data.dungeonId);
      roomId = param1.roomId;
      var _loc3_:Object = param1.players[0];
      container.gotoAndStop(vo.difficult);
      txtName.text = vo.name;
      txtMan.text = param1.players.length + "/" + vo.teamMaxNum;
      var _loc12_:Number = Number(param1.fightPower || vo.powerMin2);
      var _loc5_:String = "#5F1E05";
      var _loc6_:String = TextManager.setColor("队长：" + Unify.getSimpleString(_loc3_.name),_loc5_);
      var _loc8_:String = TextManager.setColor("需要战力：" + _loc12_,_loc5_);
      var _loc9_:LevelRecordVO = LevelModelManager.getIns().getRecordById(vo.id);
      var _loc11_:int = 0;
      if(_loc9_)
      {
         _loc11_ = _loc9_.dailyCount;
      }
      var _loc7_:Object = EveryDaySetting.getIns().dungeonTreasure[1400100];
      var _loc4_:Number = Number(_loc7_ ? _loc7_.remainCnt : 0);
      var _loc10_:String = Unify.tip(801,_loc4_);
      var _loc2_:String = TextManager.setColor(_loc10_,"#00");
      txtMult.htmlText = _loc6_ + "<br/>" + _loc8_ + "<br/>" + _loc2_;
      if(param1.players.length >= vo.teamMaxNum - 1)
      {
         mans.gotoAndStop(2);
      }
      else
      {
         mans.gotoAndStop(1);
      }
      iconLoad.load(iconLoad.getIconUrl("boss/" + vo.icon),30,30);
      this.iconLock.visible = !!param1.lock;
   }
   
   override public function dispose() : void
   {
      btnAdd.removeEventListener("click",onClick);
   }
}
