package modules.newPlayerTask.view
{
   import com.ywxgame.models.manager.TaskManager;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.newPlayerTask.model.NewPlayerTaskProxy;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   
   public class NPContentView extends BasicView
   {
      
      private var items:Array = [];
      
      private var datas:Array;
      
      private var total:int = 5;
      
      private var day:int;
      
      private var txtTip:TextField;
      
      public function NPContentView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("contentPanel");
         super.render();
         this.createItem();
         txtTip = TextManager.createTextMultiline(263,95,380,96,16,0);
         this.addChild(txtTip);
         update();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < total)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,0,-2,251,194);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         datas = param1.vos;
         day = param1.day;
         update();
      }
      
      public function update() : void
      {
         var _loc8_:int = 0;
         var _loc4_:Item = null;
         var _loc3_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc5_:int = 0;
         var _loc7_:Number = NaN;
         var _loc2_:String = null;
         var _loc1_:String = null;
         if(datas && isActivity)
         {
            Unify.hide(items);
            _loc8_ = 0;
            while(_loc8_ < datas.length)
            {
               _loc4_ = items[_loc8_];
               _loc4_.setData(datas[_loc8_]);
               _loc4_.visible = true;
               _loc8_++;
            }
            _loc3_ = DateModelManager.getIns().oneDayMillisecond;
            _loc6_ = GameData.serverTime;
            _loc5_ = TaskManager.getIns().getNewPlayerCurrDay();
            _loc7_ = _loc6_ + (day - _loc5_) * _loc3_;
            _loc2_ = DateModelManager.getIns().getFullDatetimeOther(_loc7_);
            _loc2_ = DateModelManager.getIns().getDateFormat(_loc2_,1,2);
            _loc1_ = NewPlayerTaskProxy.getOverTime();
            txtTip.text = ItemVoManager.getIns().getTipReplaces(429,[day,_loc2_,_loc1_]);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.TaskManager;
import com.ywxgame.models.vo.TaskDataVo;
import flash.text.TextField;
import models.vo.module.GrowthNewPlayerTaskVo;
import models.vo.module.ItemVoManager;
import models.vo.module.NewPlayerTaskVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.prop.PropBody;
import org.moon.TextManager;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;
import org.moon.sun.McMoreButton;

class Item extends BasicView
{
   
   private var btnGet:McMoreButton;
   
   private var txtTip:TextField;
   
   private var total:int = 2;
   
   private var vo:NewPlayerTaskVo;
   
   private var taskDataVo:TaskDataVo;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClip("contentItem");
      btnGet = this.createMcMoreButton("btnGet");
      this.txtTip = TextManager.createTextMultiline(6,23,175,50,16);
      this.addChild(this.txtTip);
      this.propMessage = this.createPropBodyMessage(182,6,total,total,5);
   }
   
   override protected function addMcBtnEvent(param1:McButton) : void
   {
      param1.addEvent();
      param1.isButtonModel = true;
      param1.newAddEventListener("event-up",onMoonHandler);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      if(taskDataVo.status == 2)
      {
         btnGet.isButtonModel = false;
      }
      this.newDispatchEvent("event-click",{
         "taskDataVo":taskDataVo,
         "newPlayerTaskVo":vo
      });
   }
   
   public function setData(param1:NewPlayerTaskVo) : void
   {
      var _loc5_:int = 0;
      var _loc2_:PropBody = null;
      var _loc3_:String = null;
      this.vo = param1;
      this.txtTip.text = vo.name;
      this.removePropBodyAll(propMessage);
      var _loc4_:RewardVo = ItemVoManager.getIns().getConfigVoById(vo.rewardId,"Reward") as RewardVo;
      _loc5_ = 0;
      while(_loc5_ < total)
      {
         _loc2_ = this.propMessage.propBodys[_loc5_];
         if(_loc5_ < _loc4_.itemIds.length)
         {
            _loc2_.addPropByItemVo(new ItemVo(_loc4_.itemIds[_loc5_],_loc4_.itemNums[_loc5_]));
         }
         _loc5_++;
      }
      this.addPropBodyEvent(propMessage);
      taskDataVo = TaskManager.getIns().getNewPlayerData(vo.id);
      if(vo is GrowthNewPlayerTaskVo)
      {
         taskDataVo = TaskManager.getIns().getGrowthCollectTask(vo.id);
      }
      if(taskDataVo == null || taskDataVo.status == 3)
      {
         btnGet.isButtonModel = false;
         btnGet.buttonmc.gotoAndStop(btnGet.buttonmc.totalFrames);
      }
      else
      {
         btnGet.isButtonModel = true;
         btnGet.currentPage = taskDataVo.status == 1 ? 0 : 1;
         _loc3_ = btnGet.currentPage == 1 ? "#006600" : "#5F1E05";
         this.txtTip.htmlText = TipsManager.selectColor(this.txtTip.text,_loc3_);
      }
   }
}
