package modules.danFang.view
{
   import com.ywxgame.models.manager.DanFangManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import models.vo.module.StoveTaskVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class DanRewardView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var vos:Array;
      
      public function DanRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Item = null;
         var _loc3_:StoveTaskVo = null;
         _loc4_ = 0;
         while(_loc4_ < 4)
         {
            _loc1_ = new Item(moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc4_++;
         }
         Unify.displayRank(items,1,0,5,483,166);
         var _loc2_:Array = Unify.vos("StoveTask");
         vos = [];
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.activityId == DanFangManager.getIns().helpVo.activityId)
            {
               vos.push(_loc3_);
            }
            _loc4_++;
         }
         onePageNum = 4;
         total = vos.length;
         createNumPageBar(total,683,486);
         update();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            _loc2_ = items[_loc4_];
            _loc2_.visible = false;
            if(_loc3_ < total)
            {
               _loc2_.visible = true;
               _loc2_.setData(vos[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      public function update() : void
      {
         vos.sort((function():*
         {
            var sort:Function;
            return sort = function(param1:*, param2:*):int
            {
               var _loc3_:TaskDataVo = TaskManager.getIns().getDanFangTaskData(param1.id);
               var _loc4_:TaskDataVo = TaskManager.getIns().getDanFangTaskData(param2.id);
               var _loc6_:int = int(_loc3_.status == 2 ? 0 : (_loc3_.status == 3 ? 9999999 : param1.id));
               var _loc5_:int = int(_loc4_.status == 2 ? 0 : (_loc4_.status == 3 ? 9999999 : param2.id));
               return _loc6_ - _loc5_;
            };
         })());
         numPagebar.tabbarIndex = 0;
      }
      
      public function updateCurr() : void
      {
         updateViewer(recordPage);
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
import models.vo.module.RewardVo;
import models.vo.module.StoveTaskVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;

class Item extends BasicView
{
   
   private var txt:TextField;
   
   private var vo:StoveTaskVo;
   
   private var btnReward:SimpleButton;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = addMovieClipAt("rewardItem");
      txt = this.createTextField(10,24,145,26,"left",18);
      propMessage = this.createPropBodyMessage(198,7,2,2,5);
      btnReward = this.getBtn("btnReward");
      btnReward.addEventListener("click",onClick);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc7_:int = 0;
      var _loc3_:PropBody = null;
      vo = param1 as StoveTaskVo;
      txt.text = vo.describe;
      var _loc5_:RewardVo = Unify.vo(vo.rewardId,"Reward");
      var _loc2_:Array = _loc5_.itemIds;
      var _loc4_:Array = _loc5_.itemNums;
      this.removePropBodyAll(propMessage);
      _loc7_ = 0;
      while(_loc7_ < 2)
      {
         _loc3_ = propMessage.propBodys[_loc7_];
         _loc3_.visible = false;
         if(_loc7_ < _loc2_.length)
         {
            _loc3_.visible = true;
            _loc3_.addPropByItemVo(new ItemVo(_loc2_[_loc7_],_loc4_[_loc7_]));
         }
         _loc7_++;
      }
      this.addPropBodyEvent(propMessage);
      this.hide("getIcon");
      this.show("btnReward");
      var _loc6_:TaskDataVo = TaskManager.getIns().getDanFangTaskData(vo.id);
      if(_loc6_)
      {
         if(_loc6_.status == 3)
         {
            this.show("getIcon");
            this.hide("btnReward");
         }
         else
         {
            this.buttonIsGray(btnReward,_loc6_.status == 1);
         }
      }
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"qId":vo.id});
   }
   
   override public function dispose() : void
   {
      btnReward.removeEventListener("click",onClick);
      super.dispose();
   }
}
