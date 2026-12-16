package modules.activity.view
{
   import com.ywxgame.models.manager.OnlineRewardManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import models.vo.module.OnlineRewardVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.time.TimeCountDown;
   import modules.utils.time.TimeFactory;
   
   public class AOnlineRewardView extends BasicView
   {
      
      private var item1:Item;
      
      private var item2:Item;
      
      private var total:int;
      
      private var vos:Array;
      
      private var lastId:int = 960006;
      
      public function AOnlineRewardView()
      {
         super();
         this.x = 311;
         this.y = 105;
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("onlineReward");
         this.addChildAt(mainPanel,0);
         super.render();
         this.setData();
         this.createItem();
         this.updateData();
      }
      
      private function setData() : void
      {
         vos = Unify.vos("OnlineReward");
         Unify.arraySortByParam(vos,"id");
         total = vos.length;
      }
      
      private function createItem() : void
      {
         item1 = new Item(this.getMc("item1"));
         item2 = new Item(this.getMc("item2"));
         item1.btn.addEventListener("click",onClick);
         item2.btn.addEventListener("click",onClick);
      }
      
      private function updateData() : void
      {
         var _loc1_:OnlineRewardVo = vos[total - 1];
         item2.setData(_loc1_);
         this.updateItem1();
         this.updateItem2();
         this.createTime();
         item1.checkWeek();
         item2.checkWeek();
      }
      
      private function updateItem2() : void
      {
         var _loc1_:String = OnlineRewardManager.getIns().currAndTotal;
         var _loc2_:Array = _loc1_.split("/");
         item2.txt.htmlText = item2.vo.titleDescribe.replace("num",_loc1_);
         var _loc3_:Boolean = _loc2_[0] == _loc2_[1];
         buttonIsGray(item2.btn,!_loc3_);
         var _loc4_:TaskDataVo = OnlineRewardManager.getIns().getTaskVo(lastId - 1);
         if(_loc4_ && _loc4_.status == 3)
         {
            item1.btn.visible = false;
            item1.icon.visible = true;
         }
         if(!currTask)
         {
            item2.btn.visible = false;
            item2.icon.visible = true;
         }
      }
      
      private function get currTask() : Object
      {
         return OnlineRewardManager.getIns().currTask;
      }
      
      private function getDownTime() : TimeCountDown
      {
         var _loc1_:* = null;
         var _loc2_:Object = currTask;
         if(_loc2_)
         {
            return TimeFactory.getIns().getContentTime(_loc2_.id) as TimeCountDown;
         }
         return null;
      }
      
      private function createTime() : void
      {
         var _loc1_:TimeCountDown = getDownTime();
         if(_loc1_)
         {
            _loc1_.addEventListener("change",onTime);
            _loc1_.addEventListener("complete",onTime);
            buttonIsGray(item1.btn,true);
            this.onTime(null);
         }
         else
         {
            this.item1CanGet();
         }
      }
      
      private function item1CanGet() : void
      {
         item1.txt.htmlText = "当前可领取奖励";
         buttonIsGray(item1.btn,false);
      }
      
      private function onTime(param1:Event) : void
      {
         var _loc3_:Object = null;
         var _loc2_:TimeCountDown = getDownTime();
         if(_loc2_ == null)
         {
            this.item1CanGet();
         }
         else
         {
            _loc3_ = _loc2_.timeData;
            item1.txt.htmlText = item1.vo.titleDescribe.replace("num",_loc3_.show);
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.newDispatchEvent("event-click");
      }
      
      public function update() : void
      {
         this.createTime();
         this.updateItem1();
         this.updateItem2();
      }
      
      private function updateItem1() : void
      {
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:OnlineRewardVo = null;
         var _loc2_:Object = OnlineRewardManager.getIns().currTask;
         if(_loc2_)
         {
            _loc1_ = int(_loc2_.id);
            _loc4_ = 0;
            while(_loc4_ < total)
            {
               _loc3_ = vos[_loc4_];
               if(_loc3_.id == _loc1_)
               {
                  item1.setData(_loc3_);
                  if(_loc1_ == lastId)
                  {
                     item1.setData(vos[total - 2]);
                  }
               }
               _loc4_++;
            }
         }
         else
         {
            item1.setData(vos[total - 2]);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         var _loc1_:TimeCountDown = getDownTime();
         if(_loc1_)
         {
            _loc1_.removeEventListener("change",onTime);
            _loc1_.removeEventListener("complete",onTime);
         }
         if(item1)
         {
            item1.btn.removeEventListener("click",onClick);
            item2.btn.removeEventListener("click",onClick);
            item1.dispose();
            item2.dispose();
            item1 = item2 = null;
         }
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.text.TextField;
import models.vo.module.OnlineRewardVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TextManager;

class Item extends BasicView
{
   
   public var btn:SimpleButton;
   
   public var txt:TextField;
   
   public var icon:MovieClip;
   
   public var vo:OnlineRewardVo;
   
   private var txtProp:TextField;
   
   private var total:int = 3;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      btn = this.getBtn("btn_get");
      icon = this.getMc("icon");
      txt = this.createTextField(98,0,147,25,"center",18);
      txtProp = TextManager.createTextMultiline(10,37,248,46,16);
      propMessage = this.createPropBodyMessage(29,28,total,total,5);
      Unify.displayRank(propMessage.array,total,10,0,155,-1,-1);
      this.addItem(txt);
      this.addItem(txtProp);
      this.addItem(propMessage);
      icon.visible = false;
   }
   
   public function setData(param1:OnlineRewardVo) : void
   {
      var _loc4_:RewardVo = null;
      var _loc3_:Array = null;
      var _loc5_:int = 0;
      var _loc2_:PropBody = null;
      vo = param1 as OnlineRewardVo;
      txtProp.text = "";
      Unify.hide(propMessage.array);
      this.removePropBodyAll(propMessage);
      if(vo.buffDescribe != "-1")
      {
         txtProp.htmlText = vo.buffDescribe;
      }
      else
      {
         _loc4_ = Unify.vo(vo.rewardId,"Reward") as RewardVo;
         _loc3_ = _loc4_.itemIds;
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc2_ = propMessage.propBodys[_loc5_];
            _loc2_.addPropByItemVo(new ItemVo(_loc3_[_loc5_],_loc4_.itemNums[_loc5_]));
            _loc2_.visible = true;
            _loc5_++;
         }
      }
      this.addPropBodyEvent(propMessage);
   }
   
   public function checkWeek() : void
   {
      if(!Unify.week567)
      {
         icon.visible = false;
         btn.visible = true;
         this.btnIsMouseEnabled(btn,false);
      }
   }
}
