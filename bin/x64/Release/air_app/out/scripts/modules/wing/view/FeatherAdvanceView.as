package modules.wing.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import models.vo.wing.FeatherAdvanceVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class FeatherAdvanceView extends BasicView
   {
      
      protected var itemVo:ItemVo;
      
      protected var advanceVo:FeatherAdvanceVo;
      
      private var btn_gx:McMoreButton;
      
      private var txtTicket:TextField;
      
      private var txtName1:TextField;
      
      private var txtName2:TextField;
      
      private var textItem1:TextItem;
      
      private var textItem2:TextItem;
      
      public function FeatherAdvanceView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("advancePanel");
         super.render();
         this.createProp();
         this.addTicket();
      }
      
      private function addTicket() : void
      {
         btn_gx = this.createMcMoreButton("btn_gx");
         txtTicket = this.createTextField(328,530,285,20,"left",15);
         help = new BasicHelp(this.mainPanel);
         help.setHelpTipId(902);
         txtName1 = this.createTextField(227,106,86,27,"center",20,0);
         txtName2 = this.createTextField(632,106,86,27,"center",20,0);
         textItem1 = new TextItem();
         textItem1.x = 160;
         textItem1.y = 283;
         this.addChild(textItem1);
         textItem2 = new TextItem();
         textItem2.x = 557;
         textItem2.y = 283;
         this.addChild(textItem2);
      }
      
      private function createProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         this.propMessage = this.createPropBodyMessage(0,0,3);
         var _loc3_:Array = [[240,178],[645,178],[441,424]];
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = this.propMessage.propBodys[_loc2_];
            _loc1_.x = _loc3_[_loc2_][0];
            _loc1_.y = _loc3_[_loc2_][1];
            _loc2_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:ItemVo = null;
         var _loc3_:PropBody = null;
         var _loc4_:ConsumeVo = null;
         itemVo = param1 as ItemVo;
         advanceVo = Unify.vo(itemVo.id,"FeatherAdvance");
         txtTicket.text = Unify.tip(900,advanceVo.advanceTicket);
         var _loc5_:Array = [-1,advanceVo.targetId,advanceVo.consume_subType];
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc2_ = int(_loc5_[_loc7_]);
            if(_loc2_ > 0)
            {
               _loc6_ = new ItemVo(_loc2_,0);
            }
            else
            {
               _loc6_ = itemVo;
            }
            _loc3_ = this.propMessage.propBodys[_loc7_];
            _loc3_.addPropByItemVo(_loc6_);
            if(_loc7_ == 0)
            {
               txtName1.text = _loc3_.prop.Name;
               textItem1.setData(itemVo);
            }
            else if(_loc7_ == 1)
            {
               txtName2.text = _loc3_.prop.Name;
               this.updateTextItem2();
            }
            else if(_loc7_ == 2)
            {
               _loc4_ = ConsumeManager.getIns().getShowValues(advanceVo)[0];
               _loc3_.addFenShu(_loc4_.numFormat,_loc4_.colorItem);
            }
            _loc7_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         btn_gx.currentPage = 1 - btn_gx.currentPage;
         this.updateTextItem2();
      }
      
      protected function updateTextItem2() : void
      {
         if(btn_gx.currentPage == 0)
         {
            this.textItem2.setData(itemVo,1);
         }
         else
         {
            this.textItem2.setDataTicket(itemVo);
         }
      }
      
      public function get tips() : String
      {
         var _loc1_:String = null;
         if(btn_gx.currentPage == 0)
         {
            _loc1_ = Unify.tip(904);
         }
         else
         {
            _loc1_ = Unify.tip(903,advanceVo.advanceTicket);
         }
         return _loc1_;
      }
      
      public function get param() : Object
      {
         return {
            "entityId":itemVo.entityId,
            "useTicket":btn_gx.currentPage
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import models.vo.wing.FeatherAdvanceVo;
import models.vo.wing.FeatherVo;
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
   
   public function setData(param1:ItemVo, param2:int = 0) : void
   {
      var _loc12_:FeatherAdvanceVo = null;
      var _loc4_:String = null;
      var _loc11_:Number = NaN;
      var _loc9_:Number = NaN;
      var _loc6_:TextField = null;
      var _loc5_:String = null;
      var _loc10_:String = null;
      if(param1 == null)
      {
         removeTxt();
         return;
      }
      var _loc3_:IIterator = AttrManager.iterator;
      _loc3_.reset();
      var _loc7_:int = 0;
      var _loc13_:Number = 33.5;
      removeTxt();
      var _loc8_:int = param1.id;
      if(ItemVoManager.getIns().hasConfigVoById(_loc8_,"FeatherAdvance"))
      {
         _loc12_ = ItemVoManager.getIns().getConfigVoById(_loc8_,"FeatherAdvance") as FeatherAdvanceVo;
         while(_loc3_.hasNext())
         {
            _loc4_ = String(_loc3_.next());
            _loc11_ = Number(param1[_loc4_]);
            _loc9_ = param1.getLevelAdd(_loc4_);
            if(_loc11_ > 0)
            {
               _loc6_ = TextManager.createTextField(0,_loc7_++ * _loc13_,220,_loc13_,"center",16,6233605,false);
               _loc5_ = param2 == 0 ? "" : "+" + AttributeValue.getConfigAttribute(_loc12_,_loc4_,"?");
               _loc10_ = TextManager.basicValue(AttrManager.attributeToName(_loc4_) + ": " + _loc11_ + _loc5_);
               _loc6_.htmlText = _loc10_;
               this.addChild(_loc6_);
               values.push(_loc6_);
            }
         }
         if(param2 == 1)
         {
            _loc6_ = TextManager.createTextField(0,_loc7_++ * _loc13_,220,_loc13_,"center",16,6233605,false);
            _loc6_.text = Unify.tip(901);
            this.addChild(_loc6_);
            values.push(_loc6_);
         }
      }
   }
   
   public function setDataTicket(param1:ItemVo) : void
   {
      var _loc18_:FeatherAdvanceVo = null;
      var _loc4_:String = null;
      var _loc16_:Number = NaN;
      var _loc13_:Number = NaN;
      var _loc3_:FeatherVo = null;
      var _loc5_:FeatherVo = null;
      var _loc7_:TextField = null;
      var _loc19_:Number = NaN;
      var _loc17_:Number = NaN;
      var _loc15_:Number = NaN;
      var _loc12_:Number = NaN;
      var _loc11_:int = 0;
      var _loc6_:Number = NaN;
      var _loc8_:Number = NaN;
      var _loc14_:String = null;
      if(param1 == null)
      {
         removeTxt();
         return;
      }
      var _loc2_:IIterator = AttrManager.iterator;
      _loc2_.reset();
      var _loc9_:int = 0;
      var _loc20_:Number = 33.5;
      removeTxt();
      var _loc10_:int = param1.id;
      if(ItemVoManager.getIns().hasConfigVoById(_loc10_,"FeatherAdvance"))
      {
         _loc18_ = ItemVoManager.getIns().getConfigVoById(_loc10_,"FeatherAdvance") as FeatherAdvanceVo;
         while(_loc2_.hasNext())
         {
            _loc4_ = String(_loc2_.next());
            _loc16_ = Number(param1[_loc4_]);
            _loc13_ = param1.getLevelAdd(_loc4_);
            _loc3_ = Unify.vo(_loc10_,"Feather");
            _loc5_ = Unify.vo(_loc18_.targetId,"Feather");
            if(_loc16_ > 0)
            {
               _loc7_ = TextManager.createTextField(0,_loc9_++ * _loc20_,220,_loc20_,"center",16,6233605,false);
               _loc19_ = Number(String(_loc3_[_loc4_]).split(";")[0]);
               _loc17_ = Number(String(_loc3_[_loc4_]).split(";")[1]);
               _loc15_ = Number(String(_loc5_[_loc4_]).split(";")[0]);
               _loc12_ = Number(String(_loc5_[_loc4_]).split(";")[1]);
               _loc11_ = 0;
               if(_loc19_ == _loc17_)
               {
                  _loc11_ = _loc12_ - _loc19_;
               }
               else
               {
                  _loc6_ = (_loc16_ - _loc19_) / (_loc17_ - _loc19_);
                  _loc8_ = Math.floor(_loc15_ + (_loc12_ - _loc15_) * _loc6_);
                  _loc8_ = _loc8_ < _loc15_ ? _loc15_ : _loc8_;
                  _loc11_ = _loc8_ - _loc16_;
               }
               _loc14_ = TextManager.basicValue(AttrManager.attributeToName(_loc4_) + ": " + _loc16_ + "+(" + _loc11_ + ")");
               _loc7_.htmlText = _loc14_;
               this.addChild(_loc7_);
               values.push(_loc7_);
            }
         }
         _loc7_ = TextManager.createTextField(0,_loc9_++ * _loc20_,220,_loc20_,"center",16,6233605,false);
         _loc7_.text = Unify.tip(901);
         this.addChild(_loc7_);
         values.push(_loc7_);
      }
   }
   
   public function getText(param1:Number) : TextField
   {
      return TextManager.createTextField(0,param1,290,22,"center",14,6233605,false);
   }
}
