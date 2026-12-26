package modules.refineEquip.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.refine.EquResetVo;
   import modules.utils.DisplayObjectTips;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import modules.utils.prop.ItemPart;
   import modules.utils.prop.PropAndText;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;

   public class REWashView extends REAbcView
   {

      private var txtVipTips:TextField;

      private var textItems:Vector.<TextItem> = new Vector.<TextItem>();

      private var centerTextItem:CenterTextItem;

      private var doTips:DisplayObjectTips;

      private var propText:PropAndText;

      public function REWashView()
      {
         super();
      }

      private function removeItemText() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TextItem = null;
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = textItems[_loc2_];
            _loc1_.setData(null);
            _loc2_++;
         }
         txtVipTips.text = "";
      }

      private function addCenterItemText(param1:ItemVo) : void
      {
         centerTextItem.setData(param1);
      }

      public function btnVisible(param1:Boolean) : void
      {
         mainPanel.btn_bl.visible = param1;
         mainPanel.btn_th.visible = param1;
         mainPanel["arrowBg"].visible = param1;
         mainPanel["washTitle"].visible = !param1;
      }

      override protected function render() : void
      {
         var _loc5_:int = 0;
         var _loc4_:TextItem = null;
         var _loc2_:PropBody = null;
         mainPanel = addMovieClip("washPanel");
         super.render();
         btnVisible(false);
         centerTextItem = new CenterTextItem();
         centerTextItem.x = 295;
         centerTextItem.y = 309;
         centerTextItem.newAddEventListener("event-up",onClickWash);
         this.addChild(centerTextItem);
         _loc5_ = 0;
         while(_loc5_ < 2)
         {
            _loc4_ = new TextItem();
            _loc4_.x = 174 + 240 * _loc5_;
            _loc4_.newAddEventListener("event-up",onClickWash);
            _loc4_.y = 280;
            this.addChild(_loc4_);
            textItems.push(_loc4_);
            _loc5_++;
         }
         createTextField(117,508,438,22,"center",16,16737792,false,0,"当没有选择替换或者保留，继续洗炼时，默认保留原属性。");
         txtVipTips = createTextField(130,470,438,22,"center",16);
         onePageNum = 4;
         propMessage = createPropBodyMessage(0,0,onePageNum,onePageNum);
         LayoutManager.displayRankPart(propMessage.array,[1,1,0,0,322,109],[3,3,2,0,260,192]);
         var _loc3_:Array = ["装备","道具","道具","道具"];
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc5_];
            _loc2_.addEquipName(_loc3_[_loc5_]);
            _loc5_++;
         }
         var _loc1_:Object = Unify.getWashItem(CommonConfig.equReset);
         propText = new PropAndText(_loc1_.id);
         this.addChild(propText);
         propText.setXY(415,85);
         propText.commonRight();
         propText.showTip(1);
         checkVipLevel();
         this.getBtn("btn_bl").y = this.getBtn("btn_th").y = 435;
      }

      private function onClickWash(param1:MoonEvent) : void
      {
         var _loc2_:String = param1.data.attr;
         textItems[1].setCurrAttr(_loc2_);
         this.newDispatchEvent(param1.type,param1.data);
      }

      private function checkVipLevel() : void
      {
         var _loc3_:Boolean = VipModelManager.getIns().vipVo.isEquReset == 1;
         var _loc2_:SimpleButton = getBtn("btn_submit");
         var _loc1_:SimpleButton = getBtn("btnMoneyWash");
         _loc2_.visible = _loc1_.visible = true;
         if(_loc3_)
         {
            _loc1_.visible = true;
            Unify.displayRank([_loc2_,_loc1_],2,50,0,230,470);
         }
         else
         {
            _loc1_.visible = false;
            _loc2_.x = 302;
            _loc2_.y = 470;
         }
         propText.visible = _loc1_.visible;
         doTips = new DisplayObjectTips();
         doTips.addEvent(_loc1_,0,ItemVoManager.getIns().getTipIdAndReplace(243,"num",String(CommonConfig.equResetTicket)));
      }

      public function get isTotalMaxValue() : Boolean
      {
         return centerTextItem.isTotalMaxValue;
      }

      public function get hasMaxValue() : Boolean
      {
         return centerTextItem.maxValues.length > 0;
      }

      override protected function showProp() : void
      {
         var _loc6_:EquResetVo = null;
         var _loc5_:Vector.<ConsumeVo> = undefined;
         var _loc8_:int = 0;
         var _loc7_:ConsumeVo = null;
         var _loc3_:ItemVo = null;
         var _loc4_:SimpleButton = null;
         var _loc2_:SimpleButton = null;
         btnVisible(false);
         showLuckBtn(false);
         checkVipLevel();
         removePropBodyAll(propMessage);
         removeItemText();
         if(itemVo == null)
         {
            addCenterItemText(null);
            return;
         }
         var _loc1_:PropBody = propMessage.propBodys[0];
         _loc1_.addPropByItemVo(itemVo);
         _loc1_.icon.visible = false;
         addCenterItemText(itemVo.clone);
         if(ItemVoManager.getIns().hasConfigVoById(itemVo.id,"EquReset"))
         {
            _loc6_ = ItemVoManager.getIns().getConfigVoById(itemVo.id,"EquReset") as EquResetVo;
            _loc5_ = ConsumeManager.getIns().getShowValues(_loc6_);
            _loc8_ = 0;
            while(_loc8_ < _loc5_.length)
            {
               _loc7_ = _loc5_[_loc8_];
               trace(_loc7_.numFormat,_loc7_.type,_loc7_.id);
               if(_loc7_.type == "item")
               {
                  _loc3_ = new ItemVo();
                  _loc3_.id = _loc7_.id;
                  _loc1_ = propMessage.propBodys[_loc8_ + 1];
                  _loc1_.icon.visible = false;
                  _loc1_.addPropByItemVo(_loc3_);
                  _loc1_.addFenShu(_loc7_.numFormat,_loc7_.colorItem);
               }
               _loc8_++;
            }
         }
         else
         {
            _loc4_ = getBtn("btn_submit");
            _loc2_ = getBtn("btnMoneyWash");
            _loc4_.visible = false;
            if(_loc2_.visible)
            {
               _loc2_.x = 302;
               _loc2_.y = 470;
            }
            else
            {
               txtVipTips.text = ItemVoManager.getIns().getTipsContentById(263);
            }
         }
         addPropBodyEvent(propMessage);
         showLuckBtn(true);
      }

      // 当前单机版本未提供幸运洗练面板，保留普通、道具和单条洗练。
      protected function showLuckBtn(param1:Boolean) : void
      {
      }

      private function updatePropNum() : void
      {
         var _loc1_:PropBody = null;
         var _loc3_:EquResetVo = null;
         var _loc2_:Vector.<ConsumeVo> = undefined;
         var _loc5_:int = 0;
         var _loc4_:ConsumeVo = null;
         if(ItemVoManager.getIns().hasConfigVoById(itemVo.id,"EquReset"))
         {
            _loc3_ = ItemVoManager.getIns().getConfigVoById(itemVo.id,"EquReset") as EquResetVo;
            _loc2_ = ConsumeManager.getIns().getShowValues(_loc3_);
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc4_ = _loc2_[_loc5_];
               if(_loc4_.type == "item")
               {
                  _loc1_ = propMessage.propBodys[_loc5_ + 1];
                  _loc1_.addFenShu(_loc4_.numFormat,_loc4_.colorItem);
               }
               _loc5_++;
            }
         }
         if(propText.visible)
         {
            propText.updateBag();
         }
      }

      public function setNewAttr(param1:Object) : void
      {
         btnVisible(true);
         addCenterItemText(null);
         textItems[0].setChange(null);
         textItems[0].setData(itemVo);
         var _loc2_:ItemVo = itemVo.clone;
         _loc2_.buildFromObject(param1);
         textItems[1].setChange(itemVo);
         textItems[1].setData(_loc2_);
         updatePropNum();
      }

      public function updateItemVo(param1:Object) : void
      {
         itemVo.buildFromObject(param1);
         showProp();
      }

      public function sure(param1:int) : void
      {
         itemVo = textItems[param1].itemVo;
         removeCurrAttr();
      }

      public function removeCurrAttr() : void
      {
         textItems[1].setCurrAttr(null);
      }

      override public function dispose() : void
      {
         if(doTips)
         {
            doTips.dispose();
            doTips = null;
         }
         super.dispose();
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.configs.CommonConfig;
import models.managers.VipModelManager;
import models.vo.module.EquipmentVo;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import modules.abc.AttrManager;
import modules.basic.BasicView;
import modules.utils.DisplayObjectTips;
import org.moon.TextManager;

class TextItem extends BasicView
{

   protected var title:TextField;

   protected var washOnes:Array = [];

   protected var values:Array = [];

   protected var valueAdds:Array = [];

   private var arrows:Array = [];

   private var oldData:Object;

   protected var dipTips:DisplayObjectTips;

   protected var isShow:Boolean;

   public var itemVo:ItemVo;

   private var currAttr:String;

   public var maxValues:Array = [];

   public function TextItem()
   {
      super();
      title = TextManager.createTextField(15,0,120,24,"left",18,6233605,false);
      this.addChild(title);
      moduleName = "refineEquip";
      isShow = VipModelManager.getIns().vipVo.isEquReset == 1;
      dipTips = new DisplayObjectTips();
   }

   protected function removeTxt() : void
   {
      var _loc4_:int = 0;
      var _loc3_:TextField = null;
      var _loc1_:MovieClip = null;
      var _loc2_:SimpleButton = null;
      _loc4_ = 0;
      while(_loc4_ < values.length)
      {
         _loc3_ = values[_loc4_];
         this.removeChild(_loc3_);
         _loc3_ = valueAdds[_loc4_];
         this.removeChild(_loc3_);
         _loc4_++;
      }
      _loc4_ = 0;
      while(_loc4_ < arrows.length)
      {
         _loc1_ = arrows[_loc4_];
         this.removeChild(_loc1_);
         _loc1_ = null;
         _loc4_++;
      }
      _loc4_ = 0;
      while(_loc4_ < washOnes.length)
      {
         _loc2_ = washOnes[_loc4_];
         _loc2_.removeEventListener("click",onWashOne);
         dipTips.removeEvent(_loc2_);
         this.removeChild(_loc2_);
         _loc2_ = null;
         _loc4_++;
      }
      values.length = valueAdds.length = arrows.length = washOnes.length = 0;
      title.text = "";
   }

   public function setChange(param1:Object) : void
   {
      oldData = param1;
   }

   public function setData(param1:ItemVo) : void
   {
      var _loc4_:String = null;
      var _loc6_:Number = NaN;
      var _loc2_:Number = NaN;
      var _loc9_:TextField = null;
      var _loc8_:TextField = null;
      var _loc7_:Number = NaN;
      var _loc5_:MovieClip = null;
      if(param1 == null)
      {
         removeTxt();
         return;
      }
      this.itemVo = param1;
      var _loc3_:IIterator = AttrManager.iterator;
      _loc3_.reset();
      var _loc11_:int = 0;
      var _loc10_:int = 22;
      removeTxt();
      if(oldData == null)
      {
         title.text = "原基础属性";
      }
      else
      {
         title.text = "新基础属性";
      }
      while(_loc3_.hasNext())
      {
         _loc4_ = String(_loc3_.next());
         _loc6_ = Number(param1[_loc4_]);
         _loc2_ = param1.getLevelAdd(_loc4_);
         if(_loc6_ > 0 || _loc2_ > 0)
         {
            _loc9_ = TextManager.createTextField(0,30 + _loc11_++ * _loc10_,140,_loc10_,"left",14,6233605,false);
            _loc8_ = TextManager.createTextField(0,30,140,_loc10_,"left",14,16724736,false);
            _loc9_.text = AttrManager.attributeToName(_loc4_) + ": " + _loc6_;
            _loc8_.x = _loc9_.width;
            _loc8_.y = _loc9_.y;
            this.addChild(_loc9_);
            this.addChild(_loc8_);
            values.push(_loc9_);
            valueAdds.push(_loc8_);
            if(oldData)
            {
               _loc7_ = Number(oldData[_loc4_]);
               _loc5_ = getMovieClip("arrow");
               if(_loc7_ < _loc6_)
               {
                  _loc5_.gotoAndStop(1);
               }
               else if(_loc7_ > _loc6_)
               {
                  _loc5_.gotoAndStop(2);
               }
               else
               {
                  _loc5_ = null;
               }
               if(_loc5_)
               {
                  _loc5_.x = _loc8_.x + _loc8_.width;
                  _loc5_.y = _loc8_.y;
                  this.addChild(_loc5_);
                  arrows.push(_loc5_);
               }
               if(isShow && currAttr == _loc4_)
               {
                  setWashOne(_loc8_.x + _loc8_.width + 20,_loc8_.y,_loc4_);
               }
            }
         }
      }
   }

   public function setCurrAttr(param1:String) : void
   {
      this.currAttr = param1;
   }

   protected function setWashOne(param1:Number, param2:Number, param3:String) : void
   {
      var _loc4_:SimpleButton = getSimpleButton("washOne");
      _loc4_.name = param3;
      _loc4_.x = param1;
      _loc4_.y = param2;
      this.addChild(_loc4_);
      var _loc5_:String = ItemVoManager.getIns().getTipIdAndReplace(270,"num",String(CommonConfig.equResetSingleAttrTicket));
      dipTips.addEvent(_loc4_,0,_loc5_);
      _loc4_.addEventListener("click",onWashOne);
      washOnes.push(_loc4_);
   }

   protected function onWashOne(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      if(isMaxValue(_loc2_.name))
      {
         this.alert(1075);
         return;
      }
      this.newDispatchEvent("event-up",{
         "entityId":itemVo.entityId,
         "attr":_loc2_.name
      });
   }

   public function isMaxValue(param1:String) : Boolean
   {
      return maxValues.indexOf(param1) >= 0;
   }

   public function get isTotalMaxValue() : Boolean
   {
      return values.length > 0 && maxValues.length == values.length;
   }
}

class CenterTextItem extends TextItem
{

   public function CenterTextItem()
   {
      super();
   }

   override protected function removeTxt() : void
   {
      var _loc3_:int = 0;
      var _loc2_:TextField = null;
      var _loc1_:SimpleButton = null;
      _loc3_ = 0;
      while(_loc3_ < values.length)
      {
         _loc2_ = values[_loc3_];
         this.removeChild(_loc2_);
         _loc3_++;
      }
      _loc3_ = 0;
      while(_loc3_ < washOnes.length)
      {
         _loc1_ = washOnes[_loc3_];
         _loc1_.removeEventListener("click",onWashOne);
         dipTips.removeEvent(_loc1_);
         this.removeChild(_loc1_);
         _loc1_ = null;
         _loc3_++;
      }
      values.length = washOnes.length = 0;
      title.text = "";
   }

   override public function setData(param1:ItemVo) : void
   {
      var _loc4_:String = null;
      var _loc5_:String = null;
      var _loc7_:Array = null;
      var _loc8_:TextField = null;
      if(param1 == null)
      {
         removeTxt();
         return;
      }
      this.itemVo = param1;
      maxValues = [];
      var _loc3_:IIterator = AttrManager.iterator;
      _loc3_.reset();
      var _loc10_:int = 0;
      var _loc9_:int = 22;
      removeTxt();
      var _loc2_:int = param1.id;
      var _loc6_:EquipmentVo = ItemVoManager.getIns().getConfigVoById(_loc2_) as EquipmentVo;
      title.text = "属性波动范围";
      title.x = 5;
      while(_loc3_.hasNext())
      {
         _loc4_ = String(_loc3_.next());
         if(_loc6_.hasOwnProperty(_loc4_))
         {
            _loc5_ = _loc6_[_loc4_];
            if(_loc5_)
            {
               _loc7_ = _loc5_.split(";");
               if(_loc7_.length == 2)
               {
                  _loc8_ = TextManager.createTextField(0,30 + _loc10_++ * _loc9_,140,_loc9_,"left",14,6233605,false);
                  _loc8_.text = AttrManager.attributeToName(_loc4_) + ": " + param1[_loc4_] + "（" + _loc7_[0] + "~" + _loc7_[1] + "）";
                  this.addChild(_loc8_);
                  values.push(_loc8_);
                  if(isShow)
                  {
                     setWashOne(_loc8_.x + _loc8_.width,_loc8_.y,_loc4_);
                     if(Number(param1[_loc4_]) == Number(_loc7_[1]))
                     {
                        maxValues.push(_loc4_);
                     }
                  }
               }
            }
         }
      }
   }
}
