package modules.petEquip.view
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
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class AdvanceView extends AbcRefineView
   {
      
      private var txtTips:TextField;
      
      private var txtNoAdvance:TextField;
      
      private var textItem:TextItem;
      
      private var btn_gx:McMoreButton;
      
      private var txtTicket:TextField;
      
      private var hideShows:Array;
      
      public var ticket:int;
      
      public var hasItem:Boolean;
      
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
         txtTips = createTextField(372,113,202,22,"center",16,16737792,false,0,"进阶后保留原来的强化等级");
         txtNoAdvance = createTextField(358,386,218,22,"center",16,0,false,0,"该宠物装备当前版本不能进阶");
         textItem = new TextItem();
         textItem.x = 330;
         textItem.y = 363;
         this.addChild(textItem);
         onePageNum = 5;
         propMessage = createPropBodyMessage(0,0,onePageNum,onePageNum);
         LayoutManager.displayRankPart(propMessage.array,[2,2,178,0,317,135],[3,3,2,0,374,220]);
         var _loc2_:Array = ["原装备","新装备","道具","道具","道具"];
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc3_];
            _loc1_.addEquipName(_loc2_[_loc3_]);
            if(_loc3_ >= 2)
            {
               propBodys.push(_loc1_);
            }
            _loc3_++;
         }
         this.addTicket();
      }
      
      private function addTicket() : void
      {
         btn_gx = this.createMcMoreButton("btn_gx");
         txtTicket = this.createTextField(343,509,263,20,"left",14);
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
      
      override protected function showProp() : void
      {
         var _loc6_:EquAdvanceVo = null;
         var _loc5_:Vector.<ConsumeVo> = undefined;
         var _loc8_:int = 0;
         var _loc7_:ConsumeVo = null;
         var _loc4_:ItemVo = null;
         removePropBodyAll(propMessage);
         if(itemVo == null)
         {
            addItemText(null);
            return;
         }
         this.hasItem = true;
         btn_gx.currentPage = 0;
         var _loc3_:PropBody = propMessage.propBodys[0];
         _loc3_.addPropByItemVo(itemVo);
         _loc3_.icon.visible = false;
         var _loc2_:Boolean = _loc3_.prop.equipmentVo.isAdvance == 1;
         var _loc1_:Boolean = false;
         setPropPos(true,3);
         if(ItemVoManager.getIns().hasConfigVoById(itemVo.id,"EquAdvance") && _loc2_)
         {
            _loc1_ = true;
            addItemText(itemVo.clone);
            _loc6_ = ItemVoManager.getIns().getConfigVoById(itemVo.id,"EquAdvance") as EquAdvanceVo;
            _loc5_ = ConsumeManager.getIns().getShowValues(_loc6_);
            setPropPos(false,3);
            setPropPos(true,_loc5_.length);
            _loc8_ = 0;
            while(_loc8_ < _loc5_.length)
            {
               _loc7_ = _loc5_[_loc8_];
               if(_loc7_.type == "item")
               {
                  _loc4_ = new ItemVo();
                  _loc4_.id = _loc7_.id;
                  _loc3_ = propMessage.propBodys[_loc8_ + 2];
                  _loc3_.icon.visible = false;
                  _loc3_.addPropByItemVo(_loc4_);
                  _loc3_.addFenShu(_loc7_.numFormat,_loc7_.colorItem);
               }
               _loc8_++;
            }
            _loc4_ = new ItemVo();
            _loc4_.part = itemVo.part;
            _loc4_.id = _loc6_.targetId;
            _loc4_.level = itemVo.level;
            _loc3_ = propMessage.propBodys[1];
            _loc3_.addPropByItemVo(_loc4_);
            _loc3_.icon.visible = false;
         }
         if(_loc1_)
         {
            Unify.hide(txtNoAdvance);
            Unify.show(getBtn("btn_submit"),txtTips,textItem);
         }
         else
         {
            Unify.show(txtNoAdvance);
            Unify.hide(getBtn("btn_submit"),txtTips,textItem);
         }
         addPropBodyEvent(propMessage);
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
      var _loc8_:EquAdvanceVo = null;
      var _loc6_:String = null;
      var _loc7_:Number = NaN;
      var _loc3_:Number = NaN;
      var _loc9_:TextField = null;
      var _loc5_:String = null;
      if(param1 == null)
      {
         removeTxt();
         return;
      }
      var _loc4_:IIterator = AttrManager.iterator;
      _loc4_.reset();
      var _loc11_:int = 0;
      var _loc10_:int = 22;
      removeTxt();
      var _loc2_:int = param1.id;
      if(ItemVoManager.getIns().hasConfigVoById(_loc2_,"EquAdvance"))
      {
         _loc8_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"EquAdvance") as EquAdvanceVo;
         while(_loc4_.hasNext())
         {
            _loc6_ = String(_loc4_.next());
            _loc7_ = Number(param1[_loc6_]);
            _loc3_ = param1.getLevelAdd(_loc6_);
            if(_loc7_ > 0 || _loc3_ > 0)
            {
               _loc9_ = TextManager.createTextField(0,_loc11_++ * _loc10_,290,_loc10_,"center",14,6233605,false);
               _loc5_ = TextManager.basicValue(AttrManager.attributeToName(_loc6_) + ": " + _loc7_ + "+" + AttributeValue.getConfigAttribute(_loc8_,_loc6_)) + TextManager.addValue("+" + _loc3_);
               _loc9_.htmlText = _loc5_;
               this.addChild(_loc9_);
               values.push(_loc9_);
            }
            else if(_loc8_.hasOwnProperty(_loc6_) && String(_loc8_[_loc6_]).split(";").length == 2)
            {
               _loc9_ = TextManager.createTextField(0,_loc11_++ * _loc10_,290,_loc10_,"center",14,6233605,false);
               _loc5_ = TextManager.basicValue(AttrManager.attributeToName(_loc6_) + ": " + _loc7_ + "+" + AttributeValue.getConfigAttribute(_loc8_,_loc6_)) + TextManager.addValue("+" + _loc3_);
               _loc9_.htmlText = _loc5_;
               this.addChild(_loc9_);
               values.push(_loc9_);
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
               if(_loc18_ > 0 || _loc15_ > 0)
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
