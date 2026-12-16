package modules.refine.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.EquipmentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.refine.EquAdvanceVo;
   import modules.basic.BasicHelp;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class AdvanceView extends AbcRefineView
   {
      
      private var txt:TextField;
      
      private var textItem:TextItem;
      
      private var pos:Array = [320,292,260];
      
      private var propBodys:Array = [];
      
      private var btn_gx:McMoreButton;
      
      private var txtTicket:TextField;
      
      private var hideShows:Array;
      
      private var targetIdNums:Object = {};
      
      public var ticket:int;
      
      public var hasItem:Boolean;
      
      public var hasConfig:Boolean;
      
      public function AdvanceView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PropBody = null;
         mainPanel = addMovieClip("advancePanel");
         super.render();
         txt = createTextField(137,85,420,22,"center",16,6233605,false,0,"进阶后保留原来的强化等级");
         textItem = new TextItem();
         textItem.x = 210;
         textItem.y = 308;
         this.addChild(textItem);
         onePageNum = 5;
         propMessage = createPropBodyMessage(0,0,onePageNum,onePageNum);
         LayoutManager.displayRankPart(propMessage.array,[2,2,215,0,184,118],[3,3,2,0,260,192]);
         var _loc2_:Array = ["原装备","新装备","道具","道具","道具"];
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            _loc1_.addEquipName(_loc2_[_loc3_]);
            if(_loc3_ > 1)
            {
               propBodys.push(_loc1_);
            }
            _loc3_++;
         }
         this.addTicket();
         this.hideBtns();
      }
      
      protected function hideBtns() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            this.hideShow(false,_loc1_);
            _loc1_++;
         }
      }
      
      protected function hideShow(param1:Boolean, param2:int) : void
      {
         this.getBtn("btnGoGet" + param2).visible = param1;
      }
      
      private function addTicket() : void
      {
         btn_gx = this.createMcMoreButton("btn_gx");
         txtTicket = this.createTextField(212,509,263,20,"left",14);
         hideShows = [btn_gx.buttonmc,txtTicket,getBtn("btn_help")];
         help = new BasicHelp(this.mainPanel);
         help.setHelpTipId(595);
         Unify.hide(hideShows);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         btn_gx.currentPage = 1 - btn_gx.currentPage;
         if(btn_gx.currentPage == 0)
         {
            this.textItem.setData(itemVo);
         }
         else
         {
            this.textItem.setDataTicket(itemVo);
         }
      }
      
      private function doTicket() : void
      {
         var _loc2_:EquAdvanceVo = null;
         var _loc1_:EquipmentVo = null;
         Unify.hide(hideShows);
         this.ticket = 0;
         if(itemVo && VipModelManager.getIns().vipVo.equAdvanceTicket == 1)
         {
            _loc2_ = Unify.vo(itemVo.id,"EquAdvance") as EquAdvanceVo;
            _loc1_ = Unify.vo(itemVo.id,"Equipment") as EquipmentVo;
            if(_loc2_.equAdvanceTicket > 0)
            {
               Unify.show(hideShows);
               this.ticket = _loc2_.equAdvanceTicket;
               txtTicket.text = Unify.tip(594,this.ticket);
               return;
            }
         }
         btn_gx.currentPage = 0;
      }
      
      public function get isTicket() : Boolean
      {
         return btn_gx.currentPage == 1;
      }
      
      private function addItemText(param1:ItemVo) : void
      {
         textItem.setData(param1);
         this.doTicket();
      }
      
      override protected function removePropBodyAll(param1:PropMessage) : void
      {
         super.removePropBodyAll(param1);
         Unify.show(param1.array);
         LayoutManager.displayRankPart(propBodys,[3,3,2,0,260,192]);
         this.hideBtns();
      }
      
      override protected function showProp() : void
      {
         var _loc9_:EquAdvanceVo = null;
         var _loc7_:Vector.<ConsumeVo> = undefined;
         var _loc6_:Array = null;
         var _loc12_:int = 0;
         var _loc11_:ConsumeVo = null;
         var _loc5_:ItemVo = null;
         var _loc1_:int = 0;
         var _loc10_:Array = null;
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         removePropBodyAll(propMessage);
         if(itemVo == null)
         {
            this.addItemText(null);
            return;
         }
         btn_gx.currentPage = 0;
         var _loc4_:PropBody = propMessage.propBodys[0];
         _loc4_.addPropByItemVo(itemVo);
         _loc4_.icon.visible = false;
         this.hasItem = true;
         this.hasConfig = !!_loc4_.prop.equipmentVo.isAdvance;
         var _loc3_:Boolean = _loc4_.prop.equipmentVo.isAdvance >= 1;
         if(ItemVoManager.getIns().hasConfigVoById(itemVo.id,"EquAdvance") && _loc3_)
         {
            addItemText(itemVo.clone);
            _loc9_ = ItemVoManager.getIns().getConfigVoById(itemVo.id,"EquAdvance") as EquAdvanceVo;
            _loc7_ = ConsumeManager.getIns().getShowValues(_loc9_);
            _loc6_ = [];
            _loc12_ = 0;
            while(_loc12_ < _loc7_.length)
            {
               _loc11_ = _loc7_[_loc12_];
               if(_loc11_.type == "item")
               {
                  _loc5_ = new ItemVo();
                  _loc5_.id = _loc11_.id;
                  _loc4_ = propMessage.propBodys[_loc12_ + 2];
                  _loc4_.icon.visible = false;
                  _loc4_.addPropByItemVo(_loc5_);
                  _loc4_.addFenShu(_loc11_.numFormat,_loc11_.colorItem);
                  _loc6_.push(_loc4_);
                  if(_loc11_.hasItem == false)
                  {
                     this.hasItem = false;
                  }
               }
               _loc12_++;
            }
            setPropBodyPos(_loc6_,true);
            _loc5_ = new ItemVo();
            _loc5_.part = itemVo.part;
            _loc5_.id = _loc9_.targetId;
            _loc5_.level = itemVo.level;
            _loc4_ = propMessage.propBodys[1];
            _loc4_.addPropByItemVo(_loc5_);
            _loc4_.icon.visible = false;
            addPropBodyEvent(propMessage);
         }
         else
         {
            addPropBodyEvent(propMessage);
         }
         _loc12_ = 2;
         while(_loc12_ <= 4)
         {
            _loc4_ = propMessage.propBodys[_loc12_];
            if(_loc4_.visible && _loc4_.prop)
            {
               _loc1_ = _loc4_.prop.ID;
               if(Unify.vo(_loc1_,"PropExchange"))
               {
                  _loc10_ = _loc4_.getNumTxtString().split("/");
                  _loc2_ = Number(_loc10_[1]) - Number(_loc10_[0]);
                  _loc8_ = _loc12_ - 1;
                  targetIdNums[_loc8_] = {
                     "num":_loc2_,
                     "id":_loc1_
                  };
                  this.hideShow(_loc2_ > 0,_loc8_);
               }
            }
            _loc12_++;
         }
      }
      
      override public function get targetIdNum() : Object
      {
         return targetIdNums;
      }
      
      override public function get targetPropId() : int
      {
         return propMessage.propBodys[4].prop.ID;
      }
      
      protected function setPropBodyPos(param1:Array, param2:*) : void
      {
         Unify.hide(propBodys);
         Unify.show(param1);
         LayoutManager.displayRankPart(propBodys,[3,3,2,0,pos[param1.length - 1],192]);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import flash.text.TextField;
import models.vo.module.EquipmentVo;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import models.vo.refine.EquAdvanceVo;
import modules.abc.AttrManager;
import modules.basic.BasicView;
import modules.utils.AttributeValue;
import modules.utils.Unify;
import org.moon.TextManager;

class TextItem extends BasicView
{
   
   private var values:Array = [];
   
   public function TextItem()
   {
      super();
   }
   
   private function removeTxt() : void
   {
      var _loc2_:int = 0;
      var _loc1_:TextField = null;
      _loc2_ = 0;
      while(_loc2_ < values.length)
      {
         _loc1_ = values[_loc2_];
         this.removeChild(_loc1_);
         _loc2_++;
      }
      values.length = 0;
   }
   
   public function setData(param1:ItemVo) : void
   {
      var _loc7_:EquAdvanceVo = null;
      var _loc3_:EquipmentVo = null;
      var _loc4_:String = null;
      var _loc13_:Number = NaN;
      var _loc11_:Number = NaN;
      var _loc8_:TextField = null;
      var _loc12_:String = null;
      var _loc5_:EquipmentVo = null;
      var _loc14_:String = null;
      var _loc6_:ItemVo = null;
      if(param1 == null)
      {
         removeTxt();
         return;
      }
      var _loc2_:IIterator = AttrManager.iterator;
      _loc2_.reset();
      var _loc9_:int = 0;
      var _loc15_:int = 22;
      removeTxt();
      var _loc10_:int = param1.id;
      if(ItemVoManager.getIns().hasConfigVoById(_loc10_,"EquAdvance"))
      {
         _loc7_ = ItemVoManager.getIns().getConfigVoById(_loc10_,"EquAdvance") as EquAdvanceVo;
         _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc10_,"Equipment") as EquipmentVo;
         while(_loc2_.hasNext())
         {
            _loc4_ = String(_loc2_.next());
            if(_loc3_.isAdvance == 1)
            {
               _loc13_ = Number(param1[_loc4_]);
               _loc11_ = param1.getLevelAdd(_loc4_);
               _loc13_ = Unify.toFixed(_loc13_);
               _loc11_ = Unify.toFixed(_loc11_);
               if(_loc13_ != 0 || _loc11_ != 0)
               {
                  _loc8_ = getText(_loc9_++ * _loc15_);
                  _loc12_ = TextManager.basicValue(AttrManager.attributeToName(_loc4_) + ": " + _loc13_ + "+" + AttributeValue.getConfigAttribute(_loc7_,_loc4_)) + TextManager.addValue("+" + _loc11_);
                  _loc8_.htmlText = _loc12_;
                  this.addChild(_loc8_);
                  values.push(_loc8_);
               }
               else if(_loc7_.hasOwnProperty(_loc4_) && String(_loc7_[_loc4_]).split(";").length == 2)
               {
                  _loc8_ = getText(_loc9_++ * _loc15_);
                  _loc12_ = TextManager.basicValue(AttrManager.attributeToName(_loc4_) + ": " + _loc13_ + "+" + AttributeValue.getConfigAttribute(_loc7_,_loc4_)) + TextManager.addValue("+" + _loc11_);
                  _loc8_.htmlText = _loc12_;
                  this.addChild(_loc8_);
                  values.push(_loc8_);
               }
            }
            else if(_loc3_.isAdvance == 2)
            {
               _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc7_.targetId,"Equipment") as EquipmentVo;
               _loc14_ = "0";
               if(_loc5_.hasOwnProperty(_loc4_))
               {
                  _loc14_ = _loc5_[_loc4_];
                  _loc14_ = _loc14_ == null ? "0" : _loc14_;
               }
               _loc6_ = new ItemVo(_loc7_.targetId);
               _loc6_.level = param1.level;
               _loc11_ = _loc6_.getLevelAdd(_loc4_);
               if(_loc14_ != "0")
               {
                  _loc13_ = int(_loc14_);
                  _loc8_ = getText(_loc9_++ * _loc15_);
                  _loc12_ = TextManager.basicValue(AttrManager.attributeToName(_loc4_) + ": " + _loc13_ + TextManager.addValue("+" + _loc11_));
                  _loc8_.htmlText = _loc12_;
                  this.addChild(_loc8_);
                  values.push(_loc8_);
               }
            }
         }
      }
   }
   
   public function setDataTicket(param1:ItemVo) : void
   {
      var _loc5_:EquAdvanceVo = null;
      var _loc3_:EquipmentVo = null;
      var _loc6_:EquipmentVo = null;
      var _loc4_:String = null;
      var _loc18_:Number = NaN;
      var _loc15_:Number = NaN;
      var _loc12_:String = null;
      var _loc8_:TextField = null;
      var _loc20_:Number = NaN;
      var _loc19_:Number = NaN;
      var _loc17_:Number = NaN;
      var _loc14_:Number = NaN;
      var _loc13_:int = 0;
      var _loc7_:Number = NaN;
      var _loc9_:Number = NaN;
      var _loc16_:String = null;
      if(param1 == null)
      {
         removeTxt();
         return;
      }
      var _loc2_:IIterator = AttrManager.iterator;
      _loc2_.reset();
      var _loc10_:int = 0;
      var _loc21_:int = 22;
      removeTxt();
      var _loc11_:int = param1.id;
      if(ItemVoManager.getIns().hasConfigVoById(_loc11_,"EquAdvance"))
      {
         _loc5_ = Unify.vo(_loc11_,"EquAdvance") as EquAdvanceVo;
         _loc3_ = Unify.vo(_loc11_,"Equipment") as EquipmentVo;
         _loc6_ = Unify.vo(_loc5_.targetId,"Equipment") as EquipmentVo;
         while(_loc2_.hasNext())
         {
            _loc4_ = String(_loc2_.next());
            if(_loc3_.isAdvance == 1)
            {
               _loc18_ = Number(param1[_loc4_]);
               _loc15_ = param1.getLevelAdd(_loc4_);
               _loc12_ = AttrManager.attributeToName(_loc4_);
               if(_loc18_ != 0 || _loc15_ != 0)
               {
                  _loc8_ = getText(_loc10_++ * _loc21_);
                  _loc20_ = Number(String(_loc3_[_loc4_]).split(";")[0]);
                  _loc19_ = Number(String(_loc3_[_loc4_]).split(";")[1]);
                  _loc17_ = Number(String(_loc6_[_loc4_]).split(";")[0]);
                  _loc14_ = Number(String(_loc6_[_loc4_]).split(";")[1]);
                  _loc13_ = 0;
                  if(_loc20_ == _loc19_)
                  {
                     _loc13_ = _loc14_ - _loc20_;
                  }
                  else
                  {
                     _loc7_ = (_loc18_ - _loc20_) / (_loc19_ - _loc20_);
                     _loc9_ = Math.floor(_loc17_ + (_loc14_ - _loc17_) * _loc7_);
                     _loc9_ = _loc9_ < _loc17_ ? _loc17_ : _loc9_;
                     _loc13_ = _loc9_ - _loc18_;
                  }
                  _loc16_ = TextManager.basicValue(_loc12_ + ": " + _loc18_ + "+(" + _loc13_ + ")") + TextManager.addValue("+" + _loc15_);
                  _loc8_.htmlText = _loc16_;
                  this.addChild(_loc8_);
                  values.push(_loc8_);
               }
               else if(_loc5_.hasOwnProperty(_loc4_) && String(_loc5_[_loc4_]).split(";").length == 2)
               {
                  _loc8_ = getText(_loc10_++ * _loc21_);
                  _loc16_ = TextManager.basicValue(_loc12_ + ": " + _loc18_ + "+" + AttributeValue.getConfigAttribute(_loc5_,_loc4_)) + TextManager.addValue("+" + _loc15_);
                  _loc8_.htmlText = _loc16_;
                  this.addChild(_loc8_);
                  values.push(_loc8_);
               }
            }
         }
      }
   }
   
   public function getText(param1:Number) : TextField
   {
      return TextManager.createTextField(0,param1,290,22,"center",14,6233605,false);
   }
}
