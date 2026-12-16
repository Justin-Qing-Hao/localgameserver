package modules.growth.view
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.manager.TipsStageMove;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.LivenessRewardVo;
   import models.vo.module.LivenessVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewScroll;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McProgressBar;
   
   public class GrowthActiveView extends BasicViewScroll
   {
      
      private var txtActiveDay:TextField;
      
      private var txtActiveWeek:TextField;
      
      private var mcBtns:Array = [];
      
      private var progress:McProgressBar;
      
      private var livenessRewards:Array;
      
      private var items:Array = [];
      
      public function GrowthActiveView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("activePanel");
         super.render();
         createScroll(792,169,491,276);
         progress = getMcProgress(mainPanel["progress"]);
         propMessage = createPropBodyMessage(412,460,2,2,84);
         TipsStageMove.getIns().initStageMoveEvent(this,this.stage);
         createText();
         createMcButtons();
         createItem();
         update();
      }
      
      private function createMcButtons() : void
      {
         var _loc5_:int = 0;
         var _loc4_:LivenessRewardVo = null;
         var _loc1_:DisplayObject = null;
         var _loc2_:McButton = null;
         var _loc3_:ItemVo = null;
         livenessRewards = ItemVoManager.getIns().getConfigVosByKey("LivenessReward");
         Unify.arraySortByParam(livenessRewards,"id");
         _loc5_ = 0;
         while(_loc5_ < livenessRewards.length)
         {
            _loc4_ = livenessRewards[_loc5_];
            if(_loc4_.describe != "-1")
            {
               _loc1_ = mainPanel["btnGet" + _loc4_.id];
               TipsStageMove.getIns().addEvent(new Rectangle(_loc1_.x,_loc1_.y,_loc1_.width,_loc1_.height),_loc4_.id,0,_loc4_.describe);
            }
            if(_loc4_.livenessType == 0)
            {
               _loc2_ = createMcButton("btnGet" + _loc4_.id);
               _loc2_.removeEvent();
               _loc2_.isButtonModel = false;
               _loc2_.buttonmc.gotoAndStop(3);
               _loc2_.data.icon = getBitmap("getIcon");
               _loc2_.data.icon.x = _loc2_.buttonmc.x - 10;
               _loc2_.data.icon.y = _loc2_.buttonmc.y;
               mcBtns.push(_loc2_);
               createTextField(454 + _loc5_ * 75,140,30,23,"center",16,0).text = "" + _loc4_.activePoint;
            }
            else if(_loc4_.livenessType == 1)
            {
               _loc3_ = new ItemVo();
               _loc3_.setItemIdNum(int(_loc4_.subType),_loc4_.count);
               propMessage.propBodys[_loc4_.id - 11].addPropByItemVo(_loc3_);
            }
            else if(_loc4_.livenessType == 2)
            {
               propMessage.propBodys[_loc4_.id - 11].visible = false;
               getBtn("btnGet" + _loc4_.id).visible = false;
            }
            _loc5_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data,"1");
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.currentTarget.name,"2");
      }
      
      private function createText() : void
      {
         txtActiveDay = createTextField(319.75,109.9,52.65,32.1,"center",24,16776960);
         txtActiveWeek = createTextField(310,488,91,23,"center",16,6233605);
         var _loc1_:TextField = createTextField(479,462.65,88.65,22.75,"left",14,6233605);
         var _loc2_:TextField = createTextField(620,462.65,96.5,22.75,"left",14,6233605);
         _loc1_.text = ItemVoManager.getIns().getConfigVoById(11,"LivenessReward").activePoint + "可领取";
         var _loc3_:LivenessRewardVo = ItemVoManager.getIns().getConfigVoById(12,"LivenessReward") as LivenessRewardVo;
         if(_loc3_.livenessType != 2)
         {
            _loc2_.text = _loc3_.activePoint + "可领取";
         }
      }
      
      private function removeItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
      }
      
      private function createItem() : void
      {
         var _loc5_:int = 0;
         var _loc4_:LivenessVo = null;
         var _loc1_:Item = null;
         this.removeItem();
         var _loc3_:Array = ItemVoManager.getIns().getConfigVosByKey("Liveness");
         Unify.arraySortByParam(_loc3_,"order");
         var _loc2_:Array = ["level","dungeonId","showPreTaskId","levelMax"];
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(Unify.checkOpen(_loc4_,_loc2_) || TaskManager.getIns().getLivenessData(_loc4_.id))
            {
               _loc1_ = new Item(this.moduleName);
               _loc1_.newAddEventListener("event-click",onClick);
               _loc1_.setData(_loc3_[_loc5_]);
               items.push(_loc1_);
               addItem(_loc1_);
            }
            _loc5_++;
         }
         changeSeat(null,-1);
         this.createMoveMask(390);
      }
      
      public function update() : void
      {
         var _loc8_:int = 0;
         var _loc7_:LivenessRewardVo = null;
         var _loc4_:McButton = null;
         var _loc3_:SimpleButton = null;
         var _loc1_:Bitmap = null;
         var _loc5_:Item = null;
         this.createItem();
         var _loc2_:int = EveryDaySetting.getIns().activePoint;
         var _loc6_:int = EveryWeekSetting.getIns().activePoint;
         txtActiveDay.text = "" + _loc2_;
         txtActiveWeek.text = "" + _loc6_;
         progress.value = _loc2_ / 150;
         _loc8_ = 0;
         while(_loc8_ < livenessRewards.length)
         {
            _loc7_ = livenessRewards[_loc8_];
            if(_loc7_.livenessType == 0)
            {
               _loc4_ = mcBtns[_loc8_];
               if(_loc7_.count == 0)
               {
                  _loc4_.buttonmc.gotoAndStop(3);
                  _loc4_.isButtonModel = true;
                  imageIsGray(_loc4_.buttonmc,true);
               }
               else if(_loc2_ >= _loc7_.activePoint)
               {
                  if(EveryDaySetting.getIns().livenessReward.hasOwnProperty(_loc7_.id))
                  {
                     mainPanel.addChild(_loc4_.data.icon);
                     _loc4_.removeEvent();
                     _loc4_.isButtonModel = false;
                     _loc4_.buttonmc.gotoAndStop(3);
                  }
                  else
                  {
                     _loc4_.addEvent();
                     _loc4_.isButtonModel = true;
                     _loc4_.buttonmc.gotoAndStop(1);
                  }
               }
            }
            else
            {
               _loc3_ = getBtn("btnGet" + _loc7_.id);
               if(_loc7_.count == 0)
               {
                  buttonIsGray(_loc3_,true);
               }
               else if(_loc6_ >= _loc7_.activePoint)
               {
                  if(EveryWeekSetting.getIns().livenessReward.hasOwnProperty(_loc7_.id))
                  {
                     _loc3_.visible = false;
                     _loc1_ = getBitmap("getIcon");
                     _loc1_.x = _loc3_.x;
                     _loc1_.y = _loc3_.y;
                     mainPanel.addChild(_loc1_);
                  }
                  else
                  {
                     buttonIsGray(_loc3_,false);
                  }
               }
               else
               {
                  buttonIsGray(_loc3_,true);
               }
            }
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < items.length)
         {
            _loc5_ = items[_loc8_];
            _loc5_.update();
            if(_loc5_.static == 2)
            {
               changeSeat(_loc5_,0);
            }
            _loc8_++;
         }
         _loc8_ = items.length - 1;
         while(_loc8_ >= 0)
         {
            _loc5_ = items[_loc8_];
            if(_loc5_.static == 3)
            {
               changeSeat(_loc5_,1);
            }
            _loc8_--;
         }
      }
      
      private function changeSeat(param1:Item, param2:int) : void
      {
         var _loc3_:int = 0;
         if(param2 >= 0)
         {
            items.splice(items.indexOf(param1),1);
            if(param2 == 0)
            {
               items.unshift(param1);
            }
            else
            {
               items.push(param1);
            }
         }
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            param1 = items[_loc3_];
            param1.y = (param1.height + 5) * _loc3_;
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(scrollBar)
         {
            scrollBar.removeFromParent(true);
            scrollBar = null;
         }
         if(items)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onClick);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         TipsStageMove.getIns().dispose();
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
import models.vo.module.LivenessVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.TipsManager;

class Item extends BasicView implements IData
{
   
   private var vo:LivenessVo;
   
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
      mainPanel = addMovieClip("itemPanel");
      btnGet = mainPanel["btn_get"];
      btnGo = mainPanel["btn_go"];
      btnGet.y = mainPanel["btn_go"].y;
      btnGet.addEventListener("click",onClick);
      btnGo.addEventListener("click",onClick);
      icon = getBitmap("getIcon");
      icon.x = btnGet.x + 11;
      icon.y = btnGet.y;
      iconLoad = new IconLoad();
      iconLoad.x = 6;
      iconLoad.y = 6;
      mainPanel.addChild(iconLoad);
      txt = TextManager.createTextMultiline(79,10,300,50,16);
      mainPanel.addChild(txt);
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
      vo = param1 as LivenessVo;
      var _loc2_:String = iconLoad.getIconUrl("growth/active/" + vo.iconId);
      iconLoad.load(_loc2_);
      update();
   }
   
   public function update() : void
   {
      var _loc10_:TaskDataVo = TaskManager.getIns().getLivenessData(vo.id);
      var _loc7_:Boolean = _loc10_ == null || _loc10_.status == 3;
      var _loc1_:int = int(_loc10_ == null ? 0 : _loc10_.progress[vo.targetId.split(";")[0]]);
      var _loc3_:int = int(vo.targetNum.split(";")[0]);
      var _loc4_:String = vo.describe;
      var _loc2_:String = _loc7_ ? "完成" : "进度：" + _loc1_ + "/" + _loc3_ + " \t活跃度+" + vo.activePoint;
      var _loc9_:String = Unify.getColor16ByNumber(6233605,"#");
      var _loc8_:String = Unify.getColor16ByNumber(6233605,"#");
      if(_loc7_ || _loc1_ >= _loc3_)
      {
         _loc8_ = Unify.getColor16ByNumber(30464,"#");
      }
      var _loc6_:Array = [_loc9_,_loc8_];
      var _loc5_:String = TipsManager.selectColors([_loc4_,_loc2_],_loc6_,true);
      txt.htmlText = _loc5_;
      btnGet.visible = false;
      btnGo.visible = false;
      if(_loc7_)
      {
         this.addChild(icon);
         static = 3;
      }
      else if(_loc10_.status == 2)
      {
         btnGet.visible = true;
         buttonIsGray(btnGet,false);
         static = 2;
      }
      else if(vo.openModule === "-1")
      {
         btnGet.visible = true;
         buttonIsGray(btnGet,false);
      }
      else
      {
         btnGo.visible = true;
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
