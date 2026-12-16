package modules.loverDay.view
{
   import com.ywxgame.face.IData;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.vo.module.LoverTaskVo;
   import models.vo.module.LoverVo;
   import modules.basic.BasicViewNumPageArrowNoText;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class LDNewPlayerView extends BasicViewNumPageArrowNoText
   {
      
      private var btnGet:McButton;
      
      private var txtTitle:TextField;
      
      private var currTaskId:int;
      
      public function LDNewPlayerView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("newPlayerPanel");
         super.render();
         this.txtTitle = this.createTextField(368,362,204,26,"center",20);
         this.btnGet = this.createMcButton("btnGet");
         this.initData();
         this.createItem();
         this.createMcNumberBar();
      }
      
      private function initData() : void
      {
         var _loc6_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:TaskDataVo = null;
         var _loc4_:Array = Unify.vos("LoverTask");
         var _loc5_:LoverVo = Unify.vo(CommonConfig.loverId,"Lover");
         var _loc3_:Array = [];
         vos = [];
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc6_];
            if(_loc2_.activityId == _loc5_.activityId)
            {
               _loc1_ = TaskManager.getIns().getLoverTaskData(_loc2_.id);
               if(_loc1_ == null || _loc1_.status == 3)
               {
                  _loc3_.push(_loc2_);
               }
               else
               {
                  vos.push(_loc2_);
               }
            }
            _loc6_++;
         }
         Unify.arraySortByParam(vos,"order");
         vos = vos.concat(_loc3_);
         this.setVosData(vos);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 3;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,onePageNum,2,2,208,188);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc4_:LoverTaskVo = param1.data as LoverTaskVo;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc2_.setBtnSelect(_loc4_.id);
            _loc3_++;
         }
         txtTitle.text = _loc4_.describe;
         currTaskId = _loc4_.id;
         this.update();
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         if(param1.currentTarget.mcname == "btnGet")
         {
            this.removeMcBtnEvent(btnGet);
            this.newDispatchEvent("event-click",{"qId":currTaskId});
         }
      }
      
      public function update() : void
      {
         var _loc1_:TaskDataVo = TaskManager.getIns().getLoverTaskData(currTaskId);
         btnGet.gotoStop(1);
         this.removeMcBtnEvent(btnGet);
         if(_loc1_ == null || _loc1_.status == 3)
         {
            btnGet.buttonIsEnabled(false);
            btnGet.buttonmc.filters = null;
            btnGet.buttonMode = false;
            btnGet.gotoStop(4);
         }
         else if(_loc1_.status == 1)
         {
            btnGet.buttonIsEnabled(false);
         }
         else if(_loc1_.status == 2)
         {
            btnGet.buttonIsEnabled(true);
            this.addMcBtnEvent(btnGet);
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc3_:Item = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:IData = null;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc4_ = getArrayIndex(_loc5_);
            if(_loc4_ < total)
            {
               _loc2_ = items[_loc5_];
               Sprite(_loc2_).visible = true;
               _loc2_.setData(vos[_loc4_]);
               if(_loc5_ == 0)
               {
                  _loc3_ = _loc2_ as Item;
               }
            }
            _loc5_++;
         }
         if(_loc3_)
         {
            _loc3_.sendSelect();
         }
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
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import models.vo.module.LoverTaskVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView implements IData
{
   
   private var mcBtn:McButton;
   
   private var propBody:PropBody;
   
   private var vo:LoverTaskVo;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("newPlayerItem");
      mcBtn = this.createMcButton("btn");
      this.propMessage = this.createPropBodyMessage(55,55);
      this.propBody = this.propMessage.propBodys[0];
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.sendSelect();
   }
   
   public function sendSelect() : void
   {
      this.newDispatchEvent("event-click",vo);
   }
   
   public function setBtnSelect(param1:int) : void
   {
      this.removeMcBtnEvent(mcBtn);
      if(param1 == vo.id)
      {
         mcBtn.buttonmc.gotoAndStop(3);
      }
      else
      {
         this.addMcBtnEvent(mcBtn);
         mcBtn.buttonmc.gotoAndStop(1);
      }
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as LoverTaskVo;
      this.setBtnSelect(-1);
      var _loc3_:RewardVo = Unify.vo(vo.rewardId,"Reward") as RewardVo;
      this.removePropBodyAll(propMessage);
      var _loc2_:ItemVo = new ItemVo(_loc3_.itemIds[0],_loc3_.itemNums[0]);
      this.propBody.addPropByItemVo(_loc2_);
      this.addPropBodyEvent(propMessage);
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop && param1.type == "mouseOver")
      {
         showTipsManager(_loc2_);
         if(mcBtn.buttonmc.currentFrame == 1)
         {
            mcBtn.buttonmc.gotoAndStop(2);
         }
      }
      else if(_loc2_.prop && param1.type == "click")
      {
         this.sendSelect();
      }
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
