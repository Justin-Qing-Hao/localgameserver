package modules.starMaze.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import xingdou.MazeDungeonManager;
   
   public class StarMazeShopView extends BasicView
   {
      
      protected var txtMoney:TextField;
      
      protected var data:Object;
      
      protected var items:Array = [];
      
      protected var len:int = 6;
      
      public function StarMazeShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("shopPanel");
         super.render();
         txtMoney = this.createTextField(654,139,70,23,"left",16,16777215);
         _loc2_ = 0;
         while(_loc2_ < len)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,2,2,2,187,172);
         this.update();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
         this.update();
      }
      
      protected function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(this.data && this.items.length != 0)
         {
            _loc2_ = 0;
            while(_loc2_ < len)
            {
               _loc1_ = items[_loc2_];
               _loc1_.setData({
                  "shop":this.data.shop[_loc2_],
                  "index":_loc2_
               });
               _loc2_++;
            }
            txtMoney.text = "" + MazeDungeonManager.getIns().coinCount;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.MazeGoodsConfigVO;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.prop.PropBody;
import org.moon.WarnBar;
import org.moon.event.MoonEvent;
import xingdou.MazeDungeonManager;

class Item extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtMoney:TextField;
   
   private var propBody:PropBody;
   
   private var index:int;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("shopItem");
      txtName = this.createTextField(80,14,160,23,"left",16,0);
      txtMoney = this.createTextField(80,38,160,23,"left");
      this.propMessage = this.createPropBodyMessage(14,10,1);
      this.propBody = this.propMessage.propBodys[0];
      this.getBtn("btnBuy").addEventListener("click",onClick);
      tipType = "mall";
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc3_:WarnBar = null;
      var _loc2_:Boolean = MazeDungeonManager.getIns().hasMaxLev({"subType":propBody.prop.ID});
      if(_loc2_)
      {
         _loc3_ = CreateComponent.createWarnBar(null,463);
         _loc3_.newAddEventListener("sure",onSureMazeClick);
         _loc3_.dataObj = index;
         return;
      }
      this.newDispatchEvent("event-click",{"index":index});
   }
   
   private function onSureMazeClick(param1:MoonEvent) : void
   {
      var _loc2_:WarnBar = param1.currentTarget as WarnBar;
      _loc2_.newRemoveEventListener("sure",onSureMazeClick);
      this.newDispatchEvent("event-click",{"index":_loc2_.dataObj});
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:int = int(param1.shop.count);
      var _loc2_:int = int(param1.shop.id);
      index = param1.index;
      var _loc4_:MazeGoodsConfigVO = ItemVoManager.getIns().getMazeGoodById(_loc2_);
      txtName.text = _loc4_.name;
      txtMoney.text = "星币：" + _loc4_.price;
      this.removePropBodyAll(propMessage);
      var _loc5_:ItemVo = new ItemVo(_loc2_,0);
      propBody.addPropByItemVo(_loc5_);
      this.addPropBodyEvent(propMessage);
      this.buttonIsGray(getBtn("btnBuy"),false);
      if(_loc4_.max > 0 && _loc3_ >= _loc4_.max)
      {
         this.buttonIsGray(getBtn("btnBuy"),true);
      }
      else if(_loc4_.max == 0)
      {
         this.buttonIsGray(getBtn("btnBuy"),true);
      }
      else if(_loc4_.max == -1)
      {
      }
   }
   
   override public function dispose() : void
   {
      if(propBody)
      {
         this.getBtn("btnBuy").removeEventListener("click",onClick);
         this.removePropBodyAll(propMessage);
         propMessage.removeFromParent(true);
         propMessage = null;
         propBody = null;
      }
      super.dispose();
   }
}
