package modules.petEquip.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.refine.EquRefineVo;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   
   public class StrongView extends AbcRefineView
   {
      
      private var txtMoney:TextField;
      
      private var txtTip:TextField;
      
      private var textItems:Vector.<TextItem> = new Vector.<TextItem>();
      
      private var x1:int;
      
      private var x2:int;
      
      private var itemIsEnough:Boolean;
      
      private var backFun:Function;
      
      public var btnCancel:SimpleButton;
      
      private var currPropBody:PropBody;
      
      private var money:int;
      
      public function StrongView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc3_:TextItem = null;
         var _loc1_:PropBody = null;
         mainPanel = addMovieClip("strongPanel");
         super.render();
         Unify.hide(mainPanel["arrowBg"]);
         txtTip = createTextField(284,377,372,22,"center",16,16711680,false);
         txtMoney = createTextField(284,411,372,22,"center",16,6233605,false);
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc3_ = new TextItem();
            _loc3_.x = 235 + 335 * _loc4_;
            _loc3_.y = 290;
            this.addChild(_loc3_);
            textItems.push(_loc3_);
            _loc4_++;
         }
         onePageNum = 3;
         propMessage = createPropBodyMessage(0,0,onePageNum,onePageNum);
         LayoutManager.displayRankPart(propMessage.array,[1,1,0,0,440,136],[2,2,10,0,408,220]);
         var _loc2_:Array = ["装备","道具","强化石"];
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            _loc1_.addEquipName(_loc2_[_loc4_]);
            if(_loc4_ == 1)
            {
               x1 = _loc1_.x;
            }
            else if(_loc4_ == 2)
            {
               x2 = _loc1_.x;
            }
            _loc4_++;
         }
         this.createCancel();
         this.setbuttonIsGray(true);
      }
      
      override protected function removePropBodyAll(param1:PropMessage) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         super.removePropBodyAll(param1);
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = param1.propBodys[_loc3_];
            _loc2_.visible = true;
            switch(_loc3_ - 1)
            {
               case 0:
                  _loc2_.x = x1;
                  break;
               case 1:
                  _loc2_.x = x2;
            }
            _loc3_++;
         }
      }
      
      private function addItemText(param1:ItemVo) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TextItem = null;
         if(param1)
         {
            param1.level--;
         }
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc2_ = textItems[_loc3_];
            if(param1)
            {
               param1.level++;
            }
            _loc2_.setData(param1);
            _loc3_++;
         }
         if(param1)
         {
            Unify.show(mainPanel["arrowBg"]);
         }
         else
         {
            Unify.hide(mainPanel["arrowBg"]);
         }
      }
      
      private function clearText() : void
      {
         txtMoney.text = "";
         txtTip.text = "";
         addItemText(null);
      }
      
      protected function setbuttonIsGray(param1:Boolean) : void
      {
         buttonIsGray(getBtn("btn_submit"),param1);
         buttonIsGray(getBtn("btn_submit_1"),param1);
      }
      
      override protected function showProp() : void
      {
         var _loc15_:ConsumeVo = null;
         var _loc13_:ConsumeVo = null;
         var _loc7_:int = 0;
         var _loc8_:ConsumeVo = null;
         var _loc2_:ItemVo = null;
         var _loc11_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc14_:uint = 0;
         removePropBodyAll(propMessage);
         clearText();
         if(itemVo == null)
         {
            return;
         }
         var _loc12_:PropBody = propMessage.propBodys[0];
         _loc12_.addPropByItemVo(itemVo);
         _loc12_.icon.visible = false;
         currPropBody = _loc12_;
         var _loc1_:Boolean = _loc12_.prop.equipmentVo.refineMax == itemVo.level;
         setbuttonIsGray(false);
         if(_loc1_)
         {
            txtTip.text = "该装备已强化达上限，进阶后可继续强化";
            setbuttonIsGray(true);
            addPropBodyEvent(propMessage);
            return;
         }
         addItemText(itemVo.clone);
         var _loc10_:String = _loc12_.prop.equipmentVo.series + "00" + (_itemVo.level + 1);
         var _loc3_:EquRefineVo = ItemVoManager.getIns().getConfigVoById(int(_loc10_),"EquRefine") as EquRefineVo;
         var _loc16_:Vector.<ConsumeVo> = ConsumeManager.getIns().getShowValues(_loc3_);
         _loc7_ = 0;
         while(_loc7_ < _loc16_.length)
         {
            _loc8_ = _loc16_[_loc7_];
            if(_loc8_.type == "item")
            {
               _loc2_ = new ItemVo();
               _loc2_.id = _loc8_.id;
               _loc12_ = propMessage.propBodys[_loc7_];
               _loc12_.icon.visible = false;
               _loc12_.addPropByItemVo(_loc2_);
               _loc12_.addFenShu(_loc8_.numFormat,_loc8_.colorItem);
               if(_loc7_ == 1)
               {
                  _loc15_ = _loc8_;
               }
               else
               {
                  _loc13_ = _loc8_;
               }
            }
            else if(_loc8_.type == "spirit")
            {
               _loc11_ = int(_loc3_.consume_count.split(";")[1]);
               txtMoney.text = "需消耗总强化道具：" + _loc11_ + "，需消耗灵魂：" + _loc8_.numFormat;
               money = int(_loc8_.numFormat);
            }
            _loc7_++;
         }
         var _loc5_:Array = _loc15_.numFormat.split("/");
         var _loc4_:Array = _loc13_.numFormat.split("/");
         itemIsEnough = true;
         if(_loc15_.hasItem)
         {
            propMessage.propBodys[1].x = propMessage.propBodys[0].x;
            propMessage.propBodys[2].visible = false;
         }
         else if(_loc13_.hasItem)
         {
            _loc6_ = int(_loc5_[0]);
            _loc9_ = int(_loc5_[1]) - _loc6_;
            propMessage.propBodys[1].addFenShu(_loc6_ + "/" + _loc6_,_loc13_.colorItem);
            propMessage.propBodys[2].addFenShu(_loc4_[0] + "/" + _loc9_,_loc13_.colorItem);
         }
         else
         {
            _loc6_ = int(_loc5_[0]);
            _loc9_ = int(_loc4_[1]) - _loc6_;
            _loc14_ = _loc15_.colorItem;
            if(int(_loc5_[0]) + int(_loc4_[0]) >= int(_loc5_[1]))
            {
               _loc14_ = ConsumeManager.getIns().hasColor;
            }
            else
            {
               itemIsEnough = false;
            }
            propMessage.propBodys[1].addFenShu(_loc6_ + "/" + _loc6_,_loc14_);
            propMessage.propBodys[2].addFenShu(_loc4_[0] + "/" + _loc9_,_loc14_);
         }
         addPropBodyEvent(propMessage);
      }
      
      public function checkItemIsEnough(param1:Function) : Boolean
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:PropBody = null;
         var _loc4_:Array = null;
         var _loc2_:int = 0;
         this.backFun = param1;
         if(!itemIsEnough)
         {
            _loc5_ = 0;
            _loc7_ = 0;
            _loc8_ = 0;
            while(_loc8_ < propMessage.propBodys.length)
            {
               _loc6_ = propMessage.propBodys[_loc8_];
               if(_loc6_.visible)
               {
                  _loc4_ = _loc6_.getNumTxtString().split("/");
                  _loc5_ += int(_loc4_[0]);
                  _loc7_ += int(_loc4_[1]);
               }
               _loc8_++;
            }
            _loc3_ = _loc7_ - _loc5_;
            _loc2_ = 101005001;
            fastBuyItem({
               "itemId":_loc2_,
               "needItem":_loc3_,
               "backFun":backBuyFun
            });
            return false;
         }
         return true;
      }
      
      protected function backBuyFun() : void
      {
         this.showProp();
         this.backFun();
      }
      
      protected function createCancel() : void
      {
         this.btnCancel = this.getBtn("btn_cancel");
         this.btnCancel.y = this.getBtn("btn_submit_1").y;
         this.addBtnEventByName("btn_cancel");
         this.addBtnTop(false);
      }
      
      public function addBtnTop(param1:Boolean) : void
      {
         this.removeCover();
         this.btnCancel.visible = param1;
         if(param1)
         {
            this.addCover(-1);
            this.addChild(btnCancel);
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.newDispatchEvent("over");
      }
      
      public function get isMaxLevel() : Boolean
      {
         return currPropBody.prop.equipmentVo.refineMax == itemVo.level;
      }
      
      public function get isNoSprite() : Boolean
      {
         return Unify.spirit < money;
      }
      
      override public function dispose() : void
      {
         if(btnCancel)
         {
            if(btnCancel.parent)
            {
               btnCancel.parent.removeChild(btnCancel);
               btnCancel = null;
            }
         }
         super.dispose();
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import models.vo.refine.EquRefineVo;
import modules.abc.AttrManager;
import modules.basic.BasicView;
import org.moon.TextManager;

class TextItem extends BasicView
{
   
   public var levelName:TextField;
   
   private var values:Array = [];
   
   private var valueAdds:Array = [];
   
   public function TextItem()
   {
      super();
      levelName = TextManager.createTextField(0,0,140,24,"center",18,6233605,false);
      this.addChild(levelName);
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
         _loc1_ = valueAdds[_loc2_];
         this.removeChild(_loc1_);
         _loc2_++;
      }
      values.length = valueAdds.length = 0;
      levelName.text = "";
   }
   
   public function setData(param1:ItemVo) : void
   {
      var _loc5_:String = null;
      var _loc6_:Number = NaN;
      var _loc3_:Number = NaN;
      var _loc9_:TextField = null;
      var _loc8_:TextField = null;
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
      var _loc2_:String = ItemVoManager.getIns().getConfigVoById(param1.id).series + "00" + param1.level;
      var _loc7_:EquRefineVo = ItemVoManager.getIns().getConfigVoById(int(_loc2_),"EquRefine") as EquRefineVo;
      levelName.text = _loc7_.refineName;
      while(_loc4_.hasNext())
      {
         _loc5_ = String(_loc4_.next());
         _loc6_ = Number(param1[_loc5_]);
         _loc3_ = param1.getLevelAdd(_loc5_);
         if(_loc6_ > 0 || _loc3_ > 0)
         {
            _loc9_ = TextManager.createTextField(0,30 + _loc11_++ * _loc10_,140,_loc10_,"left",14,6233605,false);
            _loc8_ = TextManager.createTextField(0,30,140,_loc10_,"left",14,16724736,false);
            _loc9_.text = AttrManager.attributeToName(_loc5_) + ": " + _loc6_;
            _loc8_.text = "+" + _loc3_;
            _loc8_.x = _loc9_.width;
            _loc8_.y = _loc9_.y;
            this.addChild(_loc9_);
            this.addChild(_loc8_);
            values.push(_loc9_);
            valueAdds.push(_loc8_);
         }
      }
   }
}
