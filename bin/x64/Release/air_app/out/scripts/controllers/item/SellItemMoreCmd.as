package controllers.item
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.controller.BasicUICommand;
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextField;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import modules.utils.ItemAgainSure;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SellItemMoreCmd extends BasicUICommand
   {
      
      protected var view:ItemAgainSure;
      
      protected var type:String;
      
      protected var tipId:int;
      
      protected var bagVo:BagVO;
      
      protected var txtTip:TextField;
      
      protected var items:Array = [];
      
      public function SellItemMoreCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:int = 0;
         var _loc6_:Item = null;
         "CMD_SELL_MORE_ITEM";
         var _loc7_:Object = param1.getBody();
         var _loc2_:int = int(_loc7_.total);
         var _loc4_:int = int(_loc7_.start || 0);
         bagVo = _loc7_.bagVo;
         tipId = _loc7_.tipId;
         type = _loc7_.type;
         view = new ItemAgainSure();
         this.addChild(view);
         view.hideProp();
         view.setBgSize(596,253);
         view.setBtnPos(new Point(355,354),new Point(485,354));
         view.newAddEventListener("event-click",onClick);
         txtTip = TextManager.createTextField(307,305,332,27,"center",20);
         txtTip.text = Unify.tip(tipId);
         view.addChild(txtTip);
         var _loc3_:Bitmap = MaterialManager.getIns().getBitmap("qualityTitle");
         _loc3_.x = 349;
         _loc3_.y = 184;
         view.addChild(_loc3_);
         var _loc5_:Sprite = new Sprite();
         view.addChild(_loc5_);
         _loc8_ = _loc4_;
         while(_loc8_ <= _loc2_)
         {
            _loc6_ = new Item(_loc8_);
            _loc6_.newAddEventListener("event-click",onClickItem);
            _loc5_.addChild(_loc6_);
            items.push(_loc6_);
            _loc8_++;
         }
         Unify.displayRank(items,5,20,0,0,0);
         _loc5_.y = 246;
         _loc5_.x = 940 - _loc5_.width >> 1;
         this.onClickItem(null);
      }
      
      private function onClickItem(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:IIterator = null;
         var _loc7_:ItemVo = null;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:Array = this.getQualitys();
         if(bagVo != null)
         {
            _loc4_ = 0;
            _loc3_ = bagVo.iterator;
            _loc3_.reset();
            while(_loc3_.hasNext())
            {
               _loc7_ = _loc3_.next() as ItemVo;
               if(!_loc7_.lock)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc5_.length)
                  {
                     _loc2_ = int(_loc5_[_loc6_]);
                     if(_loc7_.configVo.quality == _loc2_)
                     {
                        _loc4_ += _loc7_.configVo.resolveNum;
                     }
                     _loc6_++;
                  }
               }
            }
            txtTip.text = Unify.tip(tipId,_loc4_);
         }
      }
      
      private function getQualitys() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         var _loc1_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            if(_loc2_.hasSelect)
            {
               _loc1_.push(_loc2_.quality);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Array = null;
         var _loc4_:String = null;
         var _loc3_:Object = null;
         if(param1.data)
         {
            _loc2_ = this.getQualitys();
            if(_loc2_.length <= 0)
            {
               this.alert(0,"请选择品质");
               return;
            }
            if(type == "rune")
            {
               _loc4_ = "scene.itemHandler.batchSellRune";
            }
            else if(type == "formationFlag")
            {
               _loc4_ = "scene.formationHandler.oneKeyDiscardFormationFlag";
            }
            else if(type == "feather")
            {
               _loc4_ = "scene.wingHandler.oneKeyDiscard";
            }
            _loc3_ = {"qualitys":_loc2_};
            this.sendMessage(_loc4_,backFunction,_loc3_);
         }
         dispose();
      }
      
      private function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         view.removeFromParent(true);
         view = null;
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
      
      private function backFunction(param1:Object) : void
      {
         var _loc3_:int = 0;
         BagModelManager.getIns().type = type;
         var _loc2_:Array = param1.ids;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            BagModelManager.getIns().removeItemByEntityId(_loc2_[_loc3_]);
            _loc3_++;
         }
         facade.sendNotification("CMD_GIVE_ITEM",param1);
         facade.sendNotification("CMD_SHOW_ITEM",param1);
         facade.sendNotification("UPDATE_ITEM");
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.utils.prop.PropColor;

class Item extends BasicView
{
   
   public var box:MovieClip;
   
   public var quality:int;
   
   public function Item(param1:int)
   {
      super();
      this.moduleName = "material";
      box = this.addMovieClip("check_box");
      box.gotoAndStop(1);
      this.buttonMode = true;
      this.addEventListener("click",onClick);
      var _loc3_:String = PropColor.TYPES[param1];
      var _loc2_:uint = uint(PropColor.COLORS[param1]);
      var _loc4_:TextField = this.createTextField(25,-2,64,30,"left",22,_loc2_,true);
      _loc4_.text = _loc3_;
      this.quality = param1;
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      box.gotoAndStop(3 - box.currentFrame);
      this.newDispatchEvent("event-click");
   }
   
   public function get hasSelect() : Boolean
   {
      return box.currentFrame == 2;
   }
   
   override public function dispose() : void
   {
      this.removeEventListener("click",onClick);
      super.dispose();
   }
}
