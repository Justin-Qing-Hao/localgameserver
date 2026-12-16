package modules.formations.view
{
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   
   public class ForYanSureWashView extends BasicView
   {
      
      private var itemOld:Item;
      
      private var itemNew:Item;
      
      private var voOld:ItemVo;
      
      private var voNew:ItemVo;
      
      public function ForYanSureWashView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("wishYanSurePanel");
         super.render();
         itemOld = new Item(mainPanel["mc_old"],moduleName);
         itemNew = new Item(mainPanel["mc_new"],moduleName);
      }
      
      public function update(param1:Object) : void
      {
         voNew = new ItemVo();
         voNew.buildFromObject(param1);
         itemOld.update(voOld);
         itemNew.update(voNew);
         itemNew.updateArrow(voOld);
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
import com.ywxgame.utils.ColorConst;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.players.ItemVo;
import modules.abc.AttrManager;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.TipsManager;

class Item extends BasicView
{
   
   private var txts:Object = {};
   
   private var mcbgs:Object = {};
   
   private var arrows:Array;
   
   private var record:Array;
   
   private var total:int;
   
   public function Item(param1:MovieClip, param2:String)
   {
      var _loc6_:int = 0;
      var _loc4_:int = 0;
      var _loc3_:MovieClip = null;
      var _loc5_:TextField = null;
      super();
      this.mainPanel = param1;
      this.moduleName = param2;
      total = param1.numChildren;
      _loc6_ = 0;
      while(_loc6_ < total)
      {
         _loc4_ = _loc6_ + 1;
         _loc3_ = param1["t" + _loc4_];
         _loc5_ = this.createTextField(7,5,90,20,"left",14);
         _loc3_.addChild(_loc5_);
         txts[_loc6_] = _loc5_;
         mcbgs[_loc6_] = _loc3_;
         _loc6_++;
      }
   }
   
   public function update(param1:ItemVo) : void
   {
      var _loc5_:String = null;
      var _loc6_:int = 0;
      var _loc7_:Object = null;
      var _loc9_:int = 0;
      var _loc8_:TextField = null;
      var _loc4_:String = null;
      var _loc2_:IIterator = AttrManager.iterator;
      _loc2_.reset();
      Unify.removeChildByArray(arrows);
      var _loc3_:Array = [];
      record = [];
      arrows = [];
      while(_loc2_.hasNext())
      {
         _loc5_ = _loc2_.next() as String;
         _loc6_ = int(param1[_loc5_]);
         if(_loc6_ > 0)
         {
            _loc3_.push(AttrManager.attributeToName(_loc5_) + "：" + _loc6_);
            _loc7_ = {};
            _loc7_[_loc5_] = _loc6_;
            record.push(_loc7_);
         }
      }
      _loc9_ = 0;
      while(_loc9_ < total)
      {
         mcbgs[_loc9_].visible = false;
         if(_loc9_ < _loc3_.length)
         {
            mcbgs[_loc9_].visible = true;
            _loc8_ = txts[_loc9_];
            _loc4_ = ColorConst.string(6233605);
            _loc8_.htmlText = TipsManager.selectColor(_loc3_[_loc9_],_loc4_);
            record[_loc9_]["mcbg"] = mcbgs[_loc9_];
         }
         _loc9_++;
      }
   }
   
   public function updateArrow(param1:ItemVo) : void
   {
      var _loc7_:String = null;
      var _loc8_:int = 0;
      var _loc10_:int = 0;
      var _loc9_:Object = null;
      var _loc3_:int = 0;
      var _loc2_:MovieClip = null;
      var _loc6_:MovieClip = null;
      var _loc5_:int = 0;
      var _loc4_:IIterator = AttrManager.iterator;
      _loc4_.reset();
      while(_loc4_.hasNext())
      {
         _loc7_ = _loc4_.next() as String;
         _loc8_ = int(param1[_loc7_]);
         if(_loc8_ > 0)
         {
            _loc10_ = 0;
            while(_loc10_ < record.length)
            {
               _loc9_ = record[_loc10_];
               if(_loc9_[_loc7_] != null)
               {
                  _loc3_ = int(_loc9_[_loc7_]);
                  _loc2_ = _loc9_["mcbg"];
                  _loc6_ = this.addMovieClip("arrow",0,0,mainPanel);
                  _loc6_.x = _loc2_.x + 112;
                  _loc6_.y = _loc2_.y + 5;
                  _loc5_ = _loc8_ > _loc3_ ? 2 : (_loc8_ < _loc3_ ? 1 : 3);
                  _loc6_.gotoAndStop(_loc5_);
                  arrows.push(_loc6_);
               }
               _loc10_++;
            }
         }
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
