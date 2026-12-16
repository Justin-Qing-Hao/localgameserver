package modules.petEquip.view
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
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class WashView extends AbcRefineView
   {
      
      private var txtVipTips:TextField;
      
      private var txtNoAdvance:TextField;
      
      private var textItems:Vector.<TextItem> = new Vector.<TextItem>();
      
      private var centerTextItem:CenterTextItem;
      
      private var doTips:DisplayObjectTips;
      
      public function WashView()
      {
         super();
         txtNoAdvance = createTextField(358,386,218,22,"center",16,0,false,0,"该宠物装备当前版本不能洗炼");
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
      }
      
      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc3_:TextItem = null;
         var _loc1_:PropBody = null;
         mainPanel = addMovieClip("washPanel");
         super.render();
         btnVisible(false);
         centerTextItem = new CenterTextItem();
         centerTextItem.x = 400;
         centerTextItem.y = 337;
         centerTextItem.newAddEventListener("event-up",onClickWash);
         this.addChild(centerTextItem);
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc3_ = new TextItem();
            _loc3_.x = 235 + 335 * _loc4_;
            _loc3_.y = 290;
            _loc3_.newAddEventListener("event-up",onClickWash);
            this.addChild(_loc3_);
            textItems.push(_loc3_);
            _loc4_++;
         }
         createTextField(265,508,438,22,"center",16,16737792,false,0,"当没有选择替换或者保留，继续洗炼时，默认保留原属性。");
         txtVipTips = createTextField(130,470,438,22,"center",16);
         onePageNum = 4;
         propMessage = createPropBodyMessage(0,0,onePageNum,onePageNum);
         LayoutManager.displayRankPart(propMessage.array,[1,1,0,0,440,136],[3,3,2,0,375,219]);
         var _loc2_:Array = ["装备","道具","道具","道具"];
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            _loc1_.addEquipName(_loc2_[_loc4_]);
            if(_loc4_ >= 1)
            {
               propBodys.push(_loc1_);
            }
            _loc4_++;
         }
         checkVipLevel();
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
            Unify.displayRank([_loc2_,_loc1_],2,50,0,340,458);
         }
         else
         {
            _loc1_.visible = false;
            _loc2_.x = 421;
            _loc2_.y = 458;
         }
         doTips = new DisplayObjectTips();
         doTips.addEvent(_loc1_,0,ItemVoManager.getIns().getTipIdAndReplace(1123,"num",String(CommonConfig.equPetResetTicket)));
      }
      
      override protected function showProp() : void
      {
         var _loc5_:EquResetVo = null;
         var _loc4_:Vector.<ConsumeVo> = undefined;
         var _loc7_:int = 0;
         var _loc6_:ConsumeVo = null;
         var _loc3_:ItemVo = null;
         btnVisible(false);
         checkVipLevel();
         removePropBodyAll(propMessage);
         removeItemText();
         if(itemVo == null)
         {
            addCenterItemText(null);
            return;
         }
         var _loc2_:PropBody = propMessage.propBodys[0];
         _loc2_.addPropByItemVo(itemVo);
         setPropPos(true,3);
         _loc2_.icon.visible = false;
         addCenterItemText(itemVo.clone);
         var _loc1_:Boolean = ItemVoManager.getIns().hasConfigVoById(itemVo.id,"EquReset");
         txtNoAdvance.visible = false;
         if(_loc1_)
         {
            _loc5_ = ItemVoManager.getIns().getConfigVoById(itemVo.id,"EquReset") as EquResetVo;
            _loc4_ = ConsumeManager.getIns().getShowValues(_loc5_);
            setPropPos(false,3);
            setPropPos(true,_loc4_.length);
            _loc7_ = 0;
            while(_loc7_ < _loc4_.length)
            {
               _loc6_ = _loc4_[_loc7_];
               trace(_loc6_.numFormat,_loc6_.type,_loc6_.id);
               if(_loc6_.type == "item")
               {
                  _loc3_ = new ItemVo();
                  _loc3_.id = _loc6_.id;
                  _loc2_ = propMessage.propBodys[_loc7_ + 1];
                  _loc2_.icon.visible = false;
                  _loc2_.addPropByItemVo(_loc3_);
                  _loc2_.addFenShu(_loc6_.numFormat,_loc6_.colorItem);
               }
               _loc7_++;
            }
         }
         else
         {
            centerTextItem.setData(null);
            txtNoAdvance.visible = true;
         }
         addPropBodyEvent(propMessage);
         getBtn("btn_submit").visible = _loc1_;
         if(getBtn("btnMoneyWash").visible)
         {
            getBtn("btnMoneyWash").visible = _loc1_;
         }
      }
      
      public function get hasMaxValue() : Boolean
      {
         return centerTextItem.maxValues.length > 0;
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
      title = TextManager.createTextField(0,0,140,24,"left",18,6233605,false);
      this.addChild(title);
      moduleName = "petEquip";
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
      var _loc5_:String = ItemVoManager.getIns().getTipIdAndReplace(1122,"num",String(CommonConfig.equPetResetSingleAttrTicket));
      dipTips.addEvent(_loc4_,0,_loc5_);
      _loc4_.addEventListener("click",onWashOne);
      washOnes.push(_loc4_);
   }
   
   protected function onWashOne(param1:MouseEvent) : void
   {
      var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
      if(maxValues.indexOf(_loc2_.name) >= 0)
      {
         this.alert(1075);
         return;
      }
      this.newDispatchEvent("event-up",{
         "entityId":itemVo.entityId,
         "attr":_loc2_.name
      });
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
