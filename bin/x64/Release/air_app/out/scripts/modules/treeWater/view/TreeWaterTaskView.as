package modules.treeWater.view
{
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class TreeWaterTaskView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var datas:Array = [];
      
      public function TreeWaterTaskView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var item:Item;
         var vo:Object;
         var total:int;
         onePageNum = 3;
         var i:int = 0;
         while(i < onePageNum)
         {
            item = new Item(this.moduleName);
            item.newAddEventListener("event-click",onClick);
            this.addChild(item);
            items.push(item);
            i = i + 1;
         }
         Unify.displayRank(items,1,0,5,48,244);
         datas = Unify.vos("TreeWaterTask");
         i = 0;
         while(i < datas.length)
         {
            vo = datas[i];
            if(vo.needLoad == 1 && vo.isNoKeep == 1)
            {
               datas.splice(i--,1);
            }
            i = i + 1;
         }
         datas.sort(function(param1:*, param2:*):int
         {
            var _loc3_:TaskDataVo = TaskManager.getIns().getTreeWaterTask(param1.id);
            var _loc4_:TaskDataVo = TaskManager.getIns().getTreeWaterTask(param2.id);
            return _loc3_.order - _loc4_.order;
         });
         total = int(datas.length);
         this.createNumPageBar(total,222,504);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Item = null;
         var _loc2_:Object = null;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = getArrayIndex(_loc5_);
            _loc3_ = items[_loc5_];
            if(_loc4_ < total)
            {
               _loc2_ = datas[_loc4_];
               _loc3_.setData(_loc2_);
               _loc3_.visible = true;
            }
            _loc5_++;
         }
      }
      
      public function update() : void
      {
         this.updateViewer(recordPage);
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
import models.vo.module.RewardVo;
import models.vo.module.TreeWaterTaskVo;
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
   
   private var config:TreeWaterTaskVo;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = this.addMovieClip("taskItem");
      txtTitle = this.createTextField(85,14,140,25,"left",16);
      txtExp = this.createTextField(85,41,140,25,"left",16);
      propMessage = this.createPropBodyMessage(227,11);
      iconLoad = new IconLoad();
      iconLoad.x = 10;
      iconLoad.y = 8;
      this.addChild(iconLoad);
      btnGet = this.getBtn("btnGet");
      this.addBtnEventByName("btnGet");
   }
   
   public function setData(param1:Object) : void
   {
      var _loc6_:Number = NaN;
      var _loc7_:Array = null;
      config = param1 as TreeWaterTaskVo;
      var _loc5_:TaskDataVo = TaskManager.getIns().getTreeWaterTask(config.id);
      iconLoad.load(iconLoad.getIconUrlByType("treeWater",config.iconId));
      this.removePropBodyAll(propMessage);
      var _loc9_:RewardVo = Unify.vo(config.rewardId,"Reward");
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc9_.itemIds[0],1));
      this.addPropBodyEvent(propMessage);
      txtTitle.text = config.describe;
      var _loc3_:Object = _loc5_.progress;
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
            _loc2_ = Number(_loc5_.progress[_loc7_[0]] || 0);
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
