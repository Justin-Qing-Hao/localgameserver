package modules.collect.view
{
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class CollectSelectPropView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var datas:Array = [];
      
      public function CollectSelectPropView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("propPanel");
         super.render();
         this.initData();
         onePageNum = 12;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            this.items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,19,13,182,89);
         total = datas.length;
         this.createNumPageBar(total,470,500);
      }
      
      private function initData() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:Array = Unify.vos("Collect");
         Unify.arraySortByParam(_loc1_,"order");
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = _loc1_[_loc3_];
            if(ItemVoManager.getIns().isPassLevel(_loc2_.dungeonId))
            {
               datas.push(_loc2_);
            }
            _loc3_++;
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Item = param1.currentTarget as Item;
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(datas[_loc3_]);
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(this.items.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = this.items[_loc2_];
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            this.items = null;
         }
         super.dispose();
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.CollectVo;
import models.vo.module.PropVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;

class Item extends BasicView
{
   
   private var txtName:TextField;
   
   private var vo:CollectVo;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("propItem");
      this.addBtnEventByName("btn");
      txtName = this.createTextField(83,16,76,25,"left",18);
      this.propMessage = this.createPropBodyMessage(13,15,1);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as CollectVo;
      var _loc2_:PropVo = Unify.vo(vo.id) as PropVo;
      this.txtName.text = _loc2_.name;
      this.removePropBodyAll(this.propMessage);
      this.propMessage.propBodys[0].addPropByItemVo(new ItemVo(vo.id,0));
      this.addPropBodyEvent(this.propMessage);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",vo.id);
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn");
      this.removePropBodyAll(this.propMessage);
      this.propMessage.removeFromParent(true);
      this.propMessage = null;
   }
}
