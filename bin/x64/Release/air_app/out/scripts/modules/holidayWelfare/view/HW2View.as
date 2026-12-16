package modules.holidayWelfare.view
{
   import com.ywxgame.models.manager.HWManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.vo.module.HolidayWelfareTaskVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class HW2View extends BasicView
   {
      
      private var tabbar:McTabBar;
      
      private var items:Array = [];
      
      private var vos:Array;
      
      private var total:int = 6;
      
      private var openNum:int;
      
      private var containers:Array = [];
      
      public function HW2View()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("hw2Panel");
         super.render();
         vos = Unify.vos("HolidayWelfareTask");
         this.createItem();
         tabbar = this.getMcTabBar(null);
         tabbar.tabbarIndex = 0;
         help = new BasicHelp(mainPanel);
         help.displayEvent("btnGetReward",1229);
      }
      
      override public function getMcTabBar(param1:Array, param2:MovieClip = null) : McTabBar
      {
         var _loc11_:int = 0;
         var _loc7_:MovieClip = null;
         var _loc3_:int = 0;
         var _loc10_:TextField = null;
         var _loc6_:Sprite = null;
         var _loc5_:McButton = null;
         var _loc8_:Array = null;
         var _loc9_:McTabBar = new McTabBar();
         param1 = HWManager.getIns().helpVo.labelNames.split(";");
         var _loc4_:Array = [];
         openNum = HWManager.getIns().openNum;
         _loc11_ = 0;
         while(_loc11_ < openNum)
         {
            _loc7_ = this.getMovieClip(_loc11_ == 0 ? "btnItem" : "btnItem2");
            _loc3_ = _loc11_ == 0 ? 85 : 67;
            _loc10_ = this.createTextField(8,3,_loc3_,28,"center",20);
            _loc10_.text = param1[_loc11_];
            _loc7_.addChild(_loc10_);
            _loc6_ = new Sprite();
            containers.push(_loc6_);
            _loc7_.addChild(_loc6_);
            this.addChild(_loc7_);
            _loc4_.push(_loc7_);
            _loc5_ = new McButton();
            _loc5_.buttonmc = _loc7_;
            _loc9_.addMcItem(_loc5_);
            _loc11_++;
         }
         if(_loc4_.length > 0)
         {
            _loc4_[0].x = 121;
            _loc4_[0].y = 212;
            _loc8_ = _loc4_.slice(1,_loc4_.length);
            Unify.displayRank(_loc8_,_loc8_.length,4,0,228,212);
            _loc9_.newAddEventListener("change",onTabbarChange);
         }
         return _loc9_;
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < total)
         {
            _loc1_ = new Item(moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,7,10,120,252);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         Unify.hide(items);
         this.update();
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:HolidayWelfareTaskVo = null;
         var _loc2_:Item = null;
         var _loc3_:Array = HWManager.getIns().getInitTask(tabbar.tabbarIndex);
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc1_ = int(_loc3_[_loc5_]);
            _loc4_ = HWManager.getIns().getHolidayWelfareTaskVo(_loc1_);
            if(_loc4_)
            {
               _loc2_ = items[_loc5_];
               _loc2_.visible = true;
               _loc2_.setData(_loc4_);
            }
            _loc5_++;
         }
         this.checkTabbarRed();
      }
      
      private function checkTabbarRed() : void
      {
         var _loc7_:int = 0;
         var _loc2_:Sprite = null;
         var _loc4_:int = 0;
         var _loc3_:Array = null;
         var _loc1_:int = 0;
         var _loc6_:HolidayWelfareTaskVo = null;
         var _loc5_:TaskDataVo = null;
         _loc7_ = 0;
         while(_loc7_ < containers.length)
         {
            _loc2_ = containers[_loc7_];
            _loc2_.removeChildren();
            _loc7_++;
         }
         _loc4_ = 0;
         while(_loc4_ < openNum)
         {
            _loc3_ = HWManager.getIns().getInitTask(_loc4_);
            _loc7_ = 0;
            while(_loc7_ < _loc3_.length)
            {
               _loc1_ = int(_loc3_[_loc7_]);
               _loc6_ = HWManager.getIns().getHolidayWelfareTaskVo(_loc1_);
               if(_loc6_)
               {
                  _loc5_ = TaskManager.getIns().getHolidaysData(_loc6_.id);
                  if(_loc5_)
                  {
                     if(_loc5_.status == 2)
                     {
                        _loc2_ = containers[_loc4_];
                        if(_loc2_.numChildren == 0)
                        {
                           _loc2_.addChild(Unify.redSprite);
                        }
                        break;
                     }
                  }
                  else
                  {
                     trace("找不到任务ID=" + _loc6_.id);
                  }
               }
               _loc7_++;
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.TaskManager;
import com.ywxgame.models.vo.TaskDataVo;
import flash.display.Bitmap;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import localfix.LocalHolidayUI;
import models.managers.DateModelManager;
import models.vo.module.HolidayWelfareTaskVo;
import models.vo.module.RewardVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var vo:HolidayWelfareTaskVo;
   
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
      mainPanel = addMovieClip("hw2Item");
      btnGet = mainPanel["btn_get"];
      btnGo = mainPanel["btn_go"];
      btnGet.y = mainPanel["btn_go"].y;
      btnGet.addEventListener("click",onClick);
      btnGo.addEventListener("click",onClick);
      icon = getBitmap("getIcon");
      this.addChild(icon);
      icon.x = btnGet.x + 11;
      icon.y = btnGet.y;
      icon.visible = false;
      iconLoad = new IconLoad();
      iconLoad.x = 9;
      iconLoad.y = 9;
      mainPanel.addChild(iconLoad);
      txt = TextManager.createTextMultiline(89,14,260,60,16);
      mainPanel.addChild(txt);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = null;
      var _loc3_:Object = null;
      if(vo)
      {
         _loc2_ = param1.currentTarget as SimpleButton;
         _loc3_ = {};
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
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as HolidayWelfareTaskVo;
      var _loc2_:String = iconLoad.getIconUrl("holidayWelfare/" + vo.iconId);
      iconLoad.load(_loc2_);
      update();
   }
   
   public function update() : void
   {
      if(LocalHolidayUI.item(this.vo,this.btnGet,this.btnGo,this.txt,this.icon,this))
      {
         return;
      }
      var _loc6_:Number = NaN;
      var _loc11_:TaskDataVo = TaskManager.getIns().getHolidaysData(vo.id);
      var _loc8_:Boolean = _loc11_ == null || _loc11_.status == 3;
      var _loc1_:int = int(_loc11_ == null ? 0 : _loc11_.progress[vo.targetId.split(";")[0]]);
      var _loc3_:int = int(vo.targetNum.split(";")[0]);
      if(vo.taskType == 27)
      {
         _loc6_ = DateModelManager.getIns().onlineTime;
         _loc1_ += _loc6_ / 1000;
         _loc1_ = Math.floor(_loc1_ / 60);
         _loc3_ = Math.floor(_loc3_ / 60);
      }
      var _loc12_:RewardVo = Unify.vo(vo.rewardId,"Reward") as RewardVo;
      var _loc4_:String = vo.describe;
      var _loc2_:String = _loc8_ ? "完成" : "进度：" + _loc1_ + "/" + _loc3_ + " \t积分+" + _loc12_.count;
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
      else if(_loc11_.status == 2)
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
