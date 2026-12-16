package modules.wing.view
{
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   
   public class FeatherSureView extends BasicView
   {
      
      private var itemOld:Item;
      
      private var itemNew:Item;
      
      private var voOld:ItemVo;
      
      private var voNew:ItemVo;
      
      public function FeatherSureView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("wishSurePanel");
         super.render();
         itemOld = new Item(mainPanel["mc_old"]);
         itemNew = new Item(mainPanel["mc_new"]);
      }
      
      public function update(param1:Object) : void
      {
         voNew = new ItemVo();
         voNew.buildFromObject(param1);
         itemOld.update(voOld);
         itemNew.update(voNew);
      }
      
      public function get oldData() : Object
      {
         return voOld.cloneToObject();
      }
      
      public function get newData() : Object
      {
         return voNew.cloneToObject();
      }
      
      public function get entityId() : String
      {
         return voOld.entityId;
      }
      
      public function updateOldData(param1:Object) : void
      {
         voOld = new ItemVo();
         if(param1 is ItemVo)
         {
            voOld.buildFromObject(ItemVo(param1).cloneToObject());
         }
         else
         {
            voOld.buildFromObject(param1);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.abc.AttrManager;
import modules.basic.BasicView;
import modules.utils.prop.PropColor;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   private var txts:Object = {};
   
   private var mcbgs:Object = {};
   
   private var total:int;
   
   public function Item(param1:MovieClip)
   {
      var _loc5_:int = 0;
      var _loc3_:int = 0;
      var _loc2_:MovieClip = null;
      var _loc4_:TextField = null;
      super();
      this.mainPanel = param1;
      total = param1.numChildren;
      _loc5_ = 0;
      while(_loc5_ < total)
      {
         _loc3_ = _loc5_ + 1;
         _loc2_ = param1["t" + _loc3_];
         _loc4_ = this.createTextField(7,5,90,20,"left",14,0,true);
         _loc2_.addChild(_loc4_);
         txts[_loc5_] = _loc4_;
         mcbgs[_loc5_] = _loc2_;
         _loc5_++;
      }
   }
   
   public function update(param1:ItemVo) : void
   {
      var _loc5_:String = null;
      var _loc6_:int = 0;
      var _loc8_:int = 0;
      var _loc7_:TextField = null;
      var _loc2_:IIterator = AttrManager.iterator;
      _loc2_.reset();
      var _loc4_:Array = [];
      var _loc3_:Array = [];
      while(_loc2_.hasNext())
      {
         _loc5_ = _loc2_.next() as String;
         _loc6_ = int(param1[_loc5_]);
         if(_loc6_ > 0)
         {
            _loc4_.push(PropColor.getColorByValue(_loc5_,_loc6_));
            _loc3_.push(AttrManager.attributeToName(_loc5_) + "：" + _loc6_);
         }
      }
      _loc8_ = 0;
      while(_loc8_ < total)
      {
         mcbgs[_loc8_].visible = false;
         if(_loc8_ < _loc4_.length)
         {
            mcbgs[_loc8_].visible = true;
            _loc7_ = txts[_loc8_];
            _loc7_.htmlText = TipsManager.selectColor(_loc3_[_loc8_],_loc4_[_loc8_]);
         }
         _loc8_++;
      }
   }
   
   public function updateText(param1:int, param2:String) : void
   {
      txts[param1].text = param2;
   }
   
   public function mcbg(param1:int) : MovieClip
   {
      return mcbgs[param1];
   }
}
