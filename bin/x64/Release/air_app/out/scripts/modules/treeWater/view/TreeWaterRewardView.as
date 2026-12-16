package modules.treeWater.view
{
   import modules.basic.BasicViewNumPage;
   import modules.treeWater.model.TreeWaterProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class TreeWaterRewardView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var datas:Array = [];
      
      public function TreeWaterRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var item:Item;
         var rewardIcon:Array;
         var rewardTips:Array;
         var gradeRewardId:Array;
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
         rewardIcon = TreeWaterProxy.helpVo.rewardIcon;
         rewardTips = TreeWaterProxy.helpVo.rewardTips;
         gradeRewardId = TreeWaterProxy.helpVo.gradeRewardId;
         total = int(rewardTips.length);
         i = 1;
         while(i < total)
         {
            datas.push({
               "icon":rewardIcon[i],
               "tip":rewardTips[i],
               "rewardId":gradeRewardId[i],
               "index":i
            });
            i = i + 1;
         }
         datas.sort(function(param1:*, param2:*):int
         {
            var _loc3_:int = order(param1);
            var _loc4_:int = order(param2);
            return _loc3_ - _loc4_;
         });
         this.createNumPageBar(total - 1,222,504);
      }
      
      private function order(param1:Object) : int
      {
         var _loc2_:int = TreeWaterProxy.getReward(param1.rewardId);
         if(_loc2_ == 1)
         {
            return 0;
         }
         if(_loc2_ == 2)
         {
            return 9999999;
         }
         return param1.index;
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

import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.treeWater.model.TreeWaterProxy;
import modules.utils.IconLoad;
import modules.utils.Unify;

class Item extends BasicView
{
   
   private var txtTitle:TextField;
   
   private var iconLoad:IconLoad;
   
   private var btnGet:SimpleButton;
   
   private var data:Object;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      mainPanel = this.addMovieClip("taskItem");
      txtTitle = this.createTextField(85,25,140,25,"left",16);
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
      this.data = param1;
      iconLoad.load(iconLoad.getIconUrlByType("treeWater",param1.icon));
      this.removePropBodyAll(propMessage);
      var _loc3_:RewardVo = Unify.vo(param1.rewardId,"Reward");
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc3_.itemIds[0],1));
      this.addPropBodyEvent(propMessage);
      txtTitle.text = param1.tip;
      this.hide("iconGet");
      this.hide("btnGet");
      var _loc2_:int = TreeWaterProxy.getReward(param1.rewardId);
      switch(_loc2_)
      {
         case 0:
            this.show("btnGet");
            buttonIsGray(btnGet,true);
            break;
         case 1:
            this.show("btnGet");
            buttonIsGray(btnGet,false);
            break;
         case 2:
            this.show("iconGet");
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",this.data.index);
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btnGet");
      super.dispose();
   }
}
