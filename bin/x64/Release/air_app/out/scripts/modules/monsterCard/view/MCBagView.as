package modules.monsterCard.view
{
   import com.ywxgame.models.manager.MCardManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import models.vo.module.MonsterCardVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   
   public class MCBagView extends BasicViewNumPage
   {
      
      private var cardVos:Array;
      
      protected var items:Array = [];
      
      private var lightSelect:MovieClip;
      
      private var lightMove:MovieClip;
      
      private var currPropBody:Item;
      
      public function MCBagView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("bagPanel");
         super.render();
         lightSelect = this.getMovieClip("light");
         lightSelect.gotoAndStop(2);
         lightMove = this.getMovieClip("light");
         lightMove.gotoAndStop(1);
         lightMove.mouseEnabled = false;
         this.cardVos = MCardManager.getIns().cardVos;
         this.createItem();
         this.total = this.cardVos.length;
         this.createNumPageBar(this.total,220,510);
         this.selectFirst();
      }
      
      public function update() : void
      {
         currPropBody.update();
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         onePageNum = 9;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.addEventListener("click",onClick);
            _loc1_.buttonMode = true;
            _loc1_.addEventListener("mouseOver",onClick);
            this.addChild(_loc1_);
            this.items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(this.items,3,3,8,69,108);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:MonsterCardVo = null;
         var _loc2_:Item = null;
         this.removeLight(lightSelect);
         this.removeLight(lightMove);
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc5_);
            if(_loc3_ < total)
            {
               _loc4_ = cardVos[_loc3_];
               _loc2_ = this.items[_loc5_];
               _loc2_.visible = true;
               _loc2_.setData(_loc4_);
            }
            _loc5_++;
         }
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:Item = param1.currentTarget as Item;
         if(_loc2_.isOpen)
         {
            if(param1.type == "click")
            {
               this.selectProp(_loc2_);
            }
            else if(param1.type == "mouseOver")
            {
               this.addChild(lightMove);
               lightMove.x = _loc2_.x;
               lightMove.y = _loc2_.y;
               _loc2_.addEventListener("mouseOut",onOut);
            }
         }
         else if(param1.type == "click")
         {
            alert(0,"暂未开放");
         }
      }
      
      private function onOut(param1:MouseEvent) : void
      {
         var _loc2_:Item = param1.currentTarget as Item;
         _loc2_.removeEventListener("mouseOut",onOut);
         this.removeLight(lightMove);
      }
      
      protected function selectProp(param1:Item) : void
      {
         currPropBody = param1;
         this.addChild(lightSelect);
         lightSelect.x = param1.x;
         lightSelect.y = param1.y;
         this.newDispatchEvent("event-click",param1.data);
      }
      
      protected function selectFirst() : void
      {
         this.selectProp(this.items[0]);
      }
      
      protected function removeLight(param1:MovieClip) : void
      {
         if(param1.parent)
         {
            param1.parent.removeChild(param1);
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(this.items)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = items[_loc2_];
               _loc1_.removeEventListener("click",onClick);
               _loc1_.removeEventListener("mouseOver",onClick);
               _loc1_.removeFromParent(true);
               _loc2_++;
            }
            this.items = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.MCardManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.MonsterCardVo;
import modules.basic.BasicView;
import modules.utils.IconLoad;

class Item extends BasicView
{
   
   private var container:MovieClip;
   
   private var qualy:MovieClip;
   
   private var level:MovieClip;
   
   private var vo:MonsterCardVo;
   
   private var icon:IconLoad;
   
   private var txtStar:TextField;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("cardItem");
      txtStar = this.createTextField(17,0,23,23,"left",16,0);
      this.getMc("level").addChild(txtStar);
      this.container = this.getMc("container");
      this.qualy = this.getMc("qualy");
      this.level = this.getMc("level");
      this.icon = new IconLoad();
      this.container.addChild(this.icon);
   }
   
   public function setData(param1:MonsterCardVo) : void
   {
      this.vo = param1;
      this.level.visible = param1.isOpen;
      this.level.gotoAndStop(1);
      this.qualy.gotoAndStop(1);
      if(param1.isOpen == 1)
      {
         this.qualy.gotoAndStop(param1.quality + 1);
      }
      this.icon.loadByResource(param1.resourceId,"icon1");
      this.update();
   }
   
   public function get isOpen() : Boolean
   {
      return this.vo.isOpen;
   }
   
   public function get data() : Object
   {
      return this.vo;
   }
   
   public function update() : void
   {
      var _loc1_:int = MCardManager.getIns().getBossLevel(vo.id);
      this.imageIsGray(this.icon,_loc1_ == 0);
      this.level.visible = _loc1_;
      level.visible = _loc1_;
      level.gotoAndStop(_loc1_ == 0 ? 1 : _loc1_);
      txtStar.text = "";
      if(_loc1_ > 5)
      {
         level.gotoAndStop(1);
         txtStar.text = "x" + _loc1_;
      }
      level.x = (this.width - level.width) / 2;
   }
   
   override public function dispose() : void
   {
      icon.removeFromParent(true);
      icon = null;
      vo = null;
      container = null;
      qualy = null;
      level = null;
      super.dispose();
   }
}
