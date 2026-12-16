package modules.refine.view
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.text.TextField;
   import models.vo.module.ConsumeConfigVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicBagView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class InheritView extends AbcRefineView
   {
      
      private var txtConsume:TextField;
      
      private var bagView:BasicBagView;
      
      private var item1:Item;
      
      private var item2:Item;
      
      private var propBody:PropBody;
      
      public function InheritView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("inheritPanel");
         super.render();
         this.createText();
         this.createProp();
         this.createBagView();
         this.createItem();
         this.setButton(false);
      }
      
      private function createItem() : void
      {
         item1 = new Item(this.getMc("item1"));
         item2 = new Item(this.getMc("item2"));
      }
      
      private function createProp() : void
      {
         onePageNum = 1;
         propMessage = createPropBodyMessage(295,337,onePageNum,1);
         propBody = propMessage.propBodys[0];
      }
      
      private function createText() : void
      {
         this.createTitleText(140,268,367,"点击右侧的装备进行精炼传承，只能选择同一部分",814,"center",16,11432526);
         this.createTitleText(134,491,385,"传承成功后，用于传承的装备精炼经验变为0",815,"center");
         this.txtConsume = this.createTextField(250,415,152,23);
         var _loc1_:ConsumeConfigVo = Unify.vo(19,"ConsumeConfig");
         this.txtConsume.text = "消耗：" + _loc1_.consume_count + "灵魂";
      }
      
      private function createBagView() : void
      {
         bagView = new BasicBagView();
         bagView.move(538,152);
         bagView.newAddEventListener("event-click",onBagToView);
         this.addChild(bagView);
         bagView.createBag(20,4);
      }
      
      private function onBagToView(param1:MoonEvent) : void
      {
         if(!itemVo)
         {
            alert(0,"无经验可传承");
            return;
         }
         if(itemVo.extract.level == item1.maxLevel)
         {
            alert(813);
            return;
         }
         this.removeProp();
         var _loc2_:ItemVo = param1.data as ItemVo;
         _loc2_.tempPos = 101;
         propBody.addPropByItemVo(_loc2_);
         bagView.removeItemVo(_loc2_);
         this.setButton(true);
         this.addPBEvent(propBody);
         item2.setData(_loc2_.extract);
      }
      
      private function removeProp() : void
      {
         if(propBody.prop)
         {
            bagView.addItemVo(propBody.prop.itemVo);
         }
         this.removePropBodyAll(propMessage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            this.removeProp();
            this.setButton(false);
            item2.clearData();
            TipsManager.getIns().removeTips();
         }
         else if(param1.type == "mouseOver")
         {
            showTipsManager(_loc2_);
         }
      }
      
      private function setButton(param1:Boolean) : void
      {
         this.txtConsume.visible = param1;
         this.buttonIsGray(this.getBtn("btnSumbit"),!param1);
      }
      
      override protected function showProp() : void
      {
         if(itemVo == null)
         {
            return;
         }
         this.setButton(false);
         item1.setItemVo(itemVo);
         var _loc1_:ItemVo = itemVo.clone;
         _loc1_.extract = itemVo.extract;
         item2.setItemVo(_loc1_);
         this.updateBag();
         this.removeProp();
      }
      
      public function updateBag() : void
      {
         var _loc2_:ItemVo = null;
         var _loc1_:Array = [];
         var _loc3_:IIterator = BagModelManager.getIns().equips.iterator;
         _loc3_.reset();
         while(_loc3_.hasNext())
         {
            _loc2_ = _loc3_.next() as ItemVo;
            if(_loc2_.extract.exp > 0 || _loc2_.extract.level > 0)
            {
               if(_loc2_.entityId != itemVo.entityId && _loc2_.part == itemVo.part)
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         bagView.clear();
         bagView.setItemVosAndPos(_loc1_,134,326);
      }
      
      public function clear() : void
      {
         this.removeProp();
      }
      
      public function get param() : Object
      {
         var _loc1_:String = propMessage.propBodys[0].prop.itemVo.entityId;
         return {
            "entityId":_loc1_,
            "targetId":itemVo.entityId
         };
      }
      
      public function get overstep() : int
      {
         return item2.overstep;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.players.ItemVo;
import models.vo.refine.EquExtractVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.sun.McProgressBar;
import org.moon.sun.McProgressRectBar;

class Item extends BasicView
{
   
   private var txtLevel:TextField;
   
   private var txtExp:TextField;
   
   private var progress:McProgressBar;
   
   private var itemVo:ItemVo;
   
   private var equExtractVo:EquExtractVo;
   
   private var startExp:int;
   
   private var startLevel:int;
   
   public var overstep:int;
   
   public function Item(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      progress = new McProgressRectBar();
      progress.progressmc = this.getMc("progress");
      progress.value = 0;
      txtLevel = this.createTextField(32,6,66,21,"center",14);
      txtExp = this.createTextField(27,105,83,18,"center",12,16777215);
      propMessage = createPropBodyMessage(35,34,1,1);
      this.addItem(txtLevel);
      this.addItem(txtExp);
      this.addItem(propMessage);
   }
   
   public function setItemVo(param1:ItemVo) : void
   {
      this.removePropBodyAll(propMessage);
      propMessage.propBodys[0].addPropByItemVo(param1);
      this.addPropBodyEvent(propMessage);
      this.itemVo = param1;
      this.equExtractVo = Unify.vo(param1.configVo.equExtractId,"EquExtract");
      this.updateExpLevel();
   }
   
   public function setData(param1:Object) : void
   {
      var _loc4_:int = 0;
      var _loc2_:int = 0;
      var _loc3_:int = int(param1.exp || 0);
      _loc4_ = 0;
      while(_loc4_ < param1.level)
      {
         _loc3_ += Number(this.equExtractVo.extractExp[_loc4_]);
         _loc4_++;
      }
      _loc3_ += this.startExp;
      _loc2_ += this.startLevel;
      this.setExpLevel(_loc3_,_loc2_);
   }
   
   public function clearData() : void
   {
      this.updateExpLevel();
   }
   
   private function updateExpLevel() : void
   {
      var _loc3_:int = 0;
      var _loc1_:int = int(itemVo.extract.level || 0);
      var _loc2_:int = int(itemVo.extract.exp || 0);
      _loc3_ = 0;
      while(_loc3_ < _loc1_)
      {
         _loc2_ += Number(this.equExtractVo.extractExp[_loc3_]);
         _loc3_++;
      }
      this.startExp = _loc2_;
      this.startLevel = _loc1_;
      this.setExpLevel(_loc2_,_loc1_);
   }
   
   private function setExpLevel(param1:int, param2:int) : void
   {
      var _loc9_:int = 0;
      var _loc3_:int = 0;
      var _loc6_:int = param2;
      var _loc7_:Array = this.equExtractVo.extractExp;
      var _loc8_:int = int(_loc7_.length);
      var _loc5_:int = int(_loc7_[param2]);
      overstep = 0;
      _loc9_ = 0;
      while(_loc9_ < _loc8_)
      {
         _loc3_ = int(_loc7_[_loc9_]);
         if(param1 >= _loc3_)
         {
            _loc6_ = _loc9_ + 1;
            _loc5_ = int(_loc7_[_loc6_]);
            param1 -= _loc3_;
            if(_loc6_ == maxLevel)
            {
               overstep = param1;
            }
         }
         _loc9_++;
      }
      var _loc4_:Boolean = false;
      if(_loc6_ >= maxLevel)
      {
         _loc4_ = true;
         txtExp.text = "当前已满级";
         progress.value = 1;
         param2 = int(maxLevel);
      }
      else
      {
         txtExp.text = param1 + "/" + _loc5_;
         progress.value = param1 / _loc5_;
      }
      txtLevel.text = "精炼" + _loc6_;
   }
   
   public function get maxLevel() : int
   {
      return equExtractVo.extractLevMax;
   }
}
