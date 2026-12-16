package modules.game45.view
{
   import com.ywxgame.models.manager.TaskManager;
   import modules.basic.BasicHelp;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class GameTaskView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var datas:Array;
      
      private var tabbar:McTabBar;
      
      public function GameTaskView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("taskPanel");
         super.render();
         this.createItem();
         tabbar = this.getMcTabBar(["btn1","btn2"]);
         tabbar.tabbarIndex = 0;
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(960);
         this.setData();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         this.onePageNum = 5;
         _loc2_ = 0;
         while(_loc2_ < this.onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            this.items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(this.items,1,0,8,197,110);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.setData();
      }
      
      public function setData() : void
      {
         var temps:Array = TaskManager.getIns().getGame45TaskDatas();
         datas = temps.filter(function(param1:*, param2:*, param3:*):Boolean
         {
            var _loc4_:Object = Unify.vo(param1.id,"DragonTreasureTask");
            return _loc4_.tabLabel == tabbar.tabbarIndex;
         });
         createNumPageBar(datas.length,460,515);
      }
      
      public function updateItem() : void
      {
         updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc2_:Item = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = _loc4_ + param1 * onePageNum;
            _loc2_ = items[_loc4_];
            _loc2_.visible = false;
            if(_loc3_ < datas.length)
            {
               _loc2_.visible = true;
               _loc2_.setData(datas[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      override public function removeFromParent(param1:Boolean = false) : void
      {
         if(numPagebar)
         {
            numPagebar.tabbarIndex = 0;
         }
         super.removeFromParent(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.vo.TaskDataVo;
import flash.display.Bitmap;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.DragonTreasureTaskVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var vo:DragonTreasureTaskVo;
   
   private var taskDataVo:TaskDataVo;
   
   private var iconLoad:IconLoad;
   
   private var btnGet:SimpleButton;
   
   private var btnGo:SimpleButton;
   
   private var txt:TextField;
   
   private var icon:Bitmap;
   
   public var static:int;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("taskPanelItem");
      btnGet = mainPanel["btn_get"];
      btnGo = mainPanel["btn_go"];
      btnGet.x = btnGo.x;
      btnGet.addEventListener("click",onClick);
      btnGo.addEventListener("click",onClick);
      icon = getBitmap("getIcon");
      this.addChild(icon);
      icon.x = btnGet.x + 11;
      icon.y = btnGet.y;
      icon.visible = false;
      iconLoad = new IconLoad();
      iconLoad.x = 9;
      iconLoad.y = 5;
      mainPanel.addChild(iconLoad);
      txt = TextManager.createTextMultiline(89,10,260,60,16);
      mainPanel.addChild(txt);
      propMessage = this.createPropBodyMessage(342,5,1);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      var _loc3_:Object = {};
      if(_loc2_ == btnGet)
      {
         _loc3_["id"] = vo.id;
      }
      else
      {
         _loc3_["open"] = vo.openModule;
         _loc3_["param"] = Unify.getJsonByString(vo.openModuleParam);
      }
      this.newDispatchEvent("event-click",_loc3_);
   }
   
   public function setData(param1:Object) : void
   {
      taskDataVo = param1 as TaskDataVo;
      vo = Unify.vo(taskDataVo.id,"DragonTreasureTask");
      var _loc2_:String = iconLoad.getIconUrl("holidayWelfare/" + vo.iconId);
      iconLoad.load(_loc2_);
      updateProp();
      update();
   }
   
   private function updateProp() : void
   {
      var _loc1_:RewardVo = Unify.vo(vo.rewardId,"Reward");
      this.removePropBodyAll(propMessage);
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc1_.itemIds[0],_loc1_.itemNums[0]));
      this.addPropBodyEvent(propMessage);
   }
   
   public function update() : void
   {
      var _loc6_:Number = NaN;
      var _loc8_:Boolean = taskDataVo == null || taskDataVo.status == 3;
      var _loc1_:int = int(taskDataVo == null ? 0 : taskDataVo.progress[vo.targetId.split(";")[0]]);
      var _loc3_:int = int(vo.targetNum.split(";")[0]);
      if(vo.taskType == 27)
      {
         _loc6_ = DateModelManager.getIns().onlineTime;
         _loc1_ += _loc6_ / 1000;
         _loc1_ = Math.floor(_loc1_ / 60);
         _loc3_ = Math.floor(_loc3_ / 60);
      }
      var _loc11_:RewardVo = Unify.vo(vo.rewardId,"Reward") as RewardVo;
      var _loc4_:String = vo.describe;
      var _loc2_:String = _loc8_ ? "完成" : "进度：" + _loc1_ + "/" + _loc3_;
      var _loc10_:String = Unify.getColor16ByNumber(6233605,"#");
      var _loc9_:String = Unify.getColor16ByNumber(6233605,"#");
      if(_loc8_ || _loc1_ >= _loc3_)
      {
         _loc9_ = Unify.getColor16ByNumber(30464,"#");
      }
      var _loc7_:Array = [_loc10_,_loc9_];
      var _loc5_:String = TipsManager.selectColors([_loc4_,_loc2_],_loc7_,true);
      txt.htmlText = TipsManager.line(_loc5_,12);
      btnGet.visible = false;
      btnGo.visible = false;
      icon.visible = false;
      if(_loc8_)
      {
         icon.visible = true;
         static = 3;
      }
      else if(taskDataVo.status == 2)
      {
         btnGet.visible = true;
         buttonIsGray(btnGet,false);
         static = 2;
      }
      else
      {
         btnGo.visible = vo.openModule == "-1" ? false : true;
         btnGet.visible = !btnGo.visible;
         static = 1;
      }
   }
   
   override public function dispose() : void
   {
      if(btnGet)
      {
         btnGet.removeEventListener("click",onClick);
         btnGo.removeEventListener("click",onClick);
         btnGet = null;
         btnGo = null;
      }
   }
}
