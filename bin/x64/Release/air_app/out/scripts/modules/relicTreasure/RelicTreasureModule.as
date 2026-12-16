package modules.relicTreasure
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.RelicTreasureVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.relicTreasure.model.RelicTreasureProxy;
   import modules.utils.RoleDisplay;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class RelicTreasureModule extends BasicModule
   {
      
      private var items:Array = [];
      
      private var datas:Array = [];
      
      private var btns:Object = {};
      
      private var txtNum:TextField;
      
      private var roleDisplay:RoleDisplay;
      
      public function RelicTreasureModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.createTxt();
         this.createBtn();
         this.createItem();
         this.createRole();
         this.updateView();
      }
      
      private function createRole() : void
      {
         roleDisplay = new RoleDisplay();
         roleDisplay.isOrigEquip = true;
         roleDisplay.createRole(userVo);
         roleDisplay.scale = 0.8;
         this.addChild(roleDisplay);
      }
      
      protected function createTxt() : void
      {
         var _loc3_:TextField = TextManager.createTextMultiline(795,128,140,60,16,0);
         this.addChild(_loc3_);
         var _loc1_:String = Unify.getEndTime(Unify.vo(CommonConfig.relicTreasureActivityId,"Activity"));
         var _loc2_:Array = _loc1_.split("：");
         _loc3_.htmlText = TipsManager.align(_loc2_[0] + "<br>" + _loc2_[1]);
         txtNum = this.createTextField(780,427,116,25,"left",18,16774564);
         this.createTitleText(98,55,724,"",1094,"center",18,13288060,true,2044952);
         this.createTitleText(48,425,106,"每日寻宝任务",0,"center",16,16774564);
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(1095);
      }
      
      protected function createBtn() : void
      {
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:String = null;
         var _loc2_:MovieClip = null;
         var _loc1_:Array = Unify.vos("RelicTreasure");
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc4_ = _loc1_[_loc5_];
            _loc3_ = "b" + _loc4_.id;
            _loc2_ = this.getMc(_loc3_);
            btns[_loc4_.id] = {
               "btn":_loc2_,
               "vo":_loc4_
            };
            _loc5_++;
         }
         this.updateBtn();
      }
      
      protected function createItem() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:Object = null;
         onePageNum = 4;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = new Item(this.moduleName);
            _loc2_.newAddEventListener("event-click",onTaskClick);
            this.addChild(_loc2_);
            items.push(_loc2_);
            _loc4_++;
         }
         Unify.displayRank(items,2,28,1,15,459);
         var _loc3_:Array = Unify.vos("RelicTask");
         datas = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc1_ = _loc3_[_loc4_];
            if(_loc1_.activityId == CommonConfig.relicTreasureActivityId)
            {
               datas.push(_loc1_);
            }
            _loc4_++;
         }
         Unify.arraySortByParam(datas,"id");
         updateTask();
      }
      
      public function updateBtn() : void
      {
         var _loc5_:Object = null;
         var _loc2_:MovieClip = null;
         var _loc9_:RelicTreasureVo = null;
         var _loc3_:Boolean = false;
         var _loc7_:Array = null;
         var _loc1_:Object = null;
         var _loc6_:Object = null;
         var _loc4_:Array = [];
         for(var _loc8_:String in btns)
         {
            _loc5_ = btns[_loc8_];
            _loc2_ = _loc5_.btn;
            _loc9_ = _loc5_.vo;
            _loc2_.buttonMode = false;
            _loc2_.gotoAndStop(1);
            _loc2_.removeEventListener("click",onBtnClick);
            _loc3_ = false;
            _loc7_ = [];
            if(_loc9_.prevId == 0)
            {
               _loc3_ = true;
            }
            _loc1_ = RelicTreasureProxy.relicTreasure;
            if(_loc1_.progress[_loc9_.id])
            {
               _loc3_ = true;
               _loc7_ = _loc9_.nextId.split(";");
               _loc4_ = _loc4_.concat(_loc7_);
            }
            if(!_loc3_)
            {
               if(_loc4_.indexOf(String(_loc9_.id)) >= 0)
               {
                  _loc3_ = true;
               }
            }
            if(_loc3_)
            {
               _loc2_.gotoAndStop(2);
               _loc2_.buttonMode = true;
               _loc2_.addEventListener("click",onBtnClick);
               _loc6_ = _loc1_.progress[_loc9_.id];
               if(!_loc6_)
               {
                  _loc2_.gotoAndStop(3);
               }
               if(_loc6_ && !_loc6_.win)
               {
                  _loc2_.gotoAndStop(3);
               }
            }
         }
      }
      
      private function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         var _loc3_:Object = btns[_loc2_.name.split("b")[1]];
         var _loc4_:Object = _loc3_.vo;
         this.newDispatchEvent("event-click",_loc4_);
      }
      
      private function onTaskClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("complete",param1.data);
      }
      
      public function updateTask() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = items[_loc3_];
            _loc1_ = datas[_loc3_];
            _loc2_.setData(_loc1_);
            _loc3_++;
         }
      }
      
      public function updateView() : void
      {
         txtNum.text = Unify.getItemNameNum(RelicTreasureProxy.itemId);
         this.updateBtn();
         this.updateTask();
         var _loc1_:MovieClip = this.mainPanel["b" + RelicTreasureProxy.currPos()];
         roleDisplay.x = _loc1_.x;
         roleDisplay.y = _loc1_.y;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.TaskManager;
import com.ywxgame.models.vo.TaskDataVo;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.RelicTaskVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.Unify;

class Item extends BasicView
{
   
   private var txtTitle:TextField;
   
   private var txtExp:TextField;
   
   private var iconLoad:IconLoad;
   
   private var btnGet:SimpleButton;
   
   private var config:RelicTaskVo;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = this.addMovieClip("taskItem");
      txtTitle = this.createTextField(76,5,160,25,"left",16,16774564);
      txtExp = this.createTextField(76,32,160,25,"left",16,16774564);
      propMessage = this.createPropBodyMessage(251,0);
      iconLoad = new IconLoad();
      this.addChild(iconLoad);
      btnGet = this.getBtn("btnGet");
      this.addBtnEventByName("btnGet");
   }
   
   public function setData(param1:Object) : void
   {
      var _loc6_:Number = NaN;
      var _loc7_:Array = null;
      config = param1 as RelicTaskVo;
      var _loc5_:TaskDataVo = TaskManager.getIns().getRelicTask(config.id);
      iconLoad.load(iconLoad.getIconUrlByType("relicTreasure",config.iconId));
      this.removePropBodyAll(propMessage);
      var _loc9_:RewardVo = Unify.vo(config.rewardId,"Reward");
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc9_.itemIds[0],_loc9_.itemNums[0]));
      this.addPropBodyEvent(propMessage);
      txtTitle.text = config.describe;
      var _loc3_:Object = _loc5_ ? _loc5_.progress : {};
      var _loc4_:Number = 0;
      var _loc2_:Number = Number(_loc3_[config.targetId] || 0);
      if(config.id == 870001)
      {
         _loc4_ = Number(config.targetNum) / 60;
         _loc6_ = DateModelManager.getIns().onlineTime;
         _loc2_ += _loc6_ / 1000;
         _loc2_ = Math.floor(_loc2_ / 60);
         _loc2_ = _loc2_ > _loc4_ ? _loc4_ : _loc2_;
      }
      else
      {
         _loc7_ = config.targetId.split(";");
         if(_loc7_.length >= 2)
         {
            _loc2_ = Number(_loc3_[_loc7_[0]] || 0);
            _loc4_ = Number(config.targetNum.split(";")[0]);
         }
         else
         {
            _loc4_ = Number(config.targetNum);
         }
      }
      var _loc8_:String = "进度：" + _loc2_ + "/" + _loc4_;
      txtExp.text = _loc8_;
      this.show("btnGet");
      this.hide("iconGet");
      if(_loc2_ >= _loc4_)
      {
         buttonIsGray(btnGet,false);
         if(_loc5_.status == 3)
         {
            this.show("iconGet");
            this.hide("btnGet");
         }
      }
      else
      {
         buttonIsGray(btnGet,true);
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",config);
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btnGet");
      super.dispose();
   }
}
