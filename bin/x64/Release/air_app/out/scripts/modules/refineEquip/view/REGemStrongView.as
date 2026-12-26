package modules.refineEquip.view
{
   import com.ywxgame.models.manager.RefineEquipManager;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import models.vo.refine.Equ2RefineExpVo;
   import models.vo.refine.Equ2RefineVo;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McProgressBar;

   public class REGemStrongView extends REAbcView
   {

      private var txtMoney:TextField;

      private var txtTip:TextField;

      private var textItems:Vector.<TextItem> = new Vector.<TextItem>();

      private var itemIsEnough:Boolean;

      private var currPropBody:PropBody;

      private var money:int;

      protected var mcNumberBar:McNumberBar;

      protected var progress:McProgressBar;

      protected var partItem:Object;

      protected var partOrgItem:Object;

      protected var attrBag:REAttrBagView;

      protected var data:Object;

      protected var textValues:Array = [];

      public function REGemStrongView()
      {
         super();
      }

      override protected function render() : void
      {
         var _loc4_:int = 0;
         var _loc3_:TextItem = null;
         var _loc1_:PropBody = null;
         mainPanel = addMovieClip("gemStrongPanel");
         super.render();
         txtTip = createTextField(154,460,372,22,"center",16);
         txtMoney = createTextField(167,470,372,22,"center",16,6233605,false);
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc3_ = new TextItem();
            _loc3_.x = 155 + 210 * _loc4_;
            _loc3_.y = 230;
            this.addChild(_loc3_);
            textItems.push(_loc3_);
            _loc4_++;
         }
         onePageNum = 2;
         propMessage = createPropBodyMessage(0,0,onePageNum,onePageNum);
         LayoutManager.displayRankPart(propMessage.array,[1,1,0,0,300,98],[1,1,10,0,300,361]);
         var _loc2_:Array = ["装备",""];
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            _loc1_.addEquipName(_loc2_[_loc4_]);
            _loc4_++;
         }
         progress = this.getMcProgress(mainPanel.progress);
         progress.value = 0;
         progress.setText("",280,6233605,-2);
         this.createMcNumberBar();
         this.createAttrBag();
         this.setbuttonIsGray(true);
      }

      protected function createAttrBag() : void
      {
         attrBag = new REAttrBagView(this.moduleName);
         attrBag.setType("REGemStrongView");
         this.addChild(attrBag);
         attrBag.y = 10;
         attrBag.x = -45;
         attrBag.setType("bead");
         attrBag.newAddEventListener("event-click",onAttrBag);
      }

      protected function createMcNumberBar() : void
      {
         var txt:TextField;
         var numMc:MovieClip;
         var createMcButton:*;
         if(mainPanel["numMc"])
         {
            createMcButton = function(param1:String, param2:MovieClip):McButton
            {
               var _loc3_:McButton = new McButton();
               _loc3_.buttonmc = param2[param1];
               return _loc3_;
            };
            mcNumberBar = new McNumberBar();
            mcNumberBar.newAddEventListener("change",onUpdatePage);
            txt = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
            numMc = mainPanel["numMc"];
            numMc.addChild(txt);
            txt.text = "1";
            mcNumberBar.addMcItem(createMcButton("btn_remove",numMc),"remove");
            mcNumberBar.addMcItem(createMcButton("btn_add",numMc),"add");
            mcNumberBar.addTextItem(txt);
            mcNumberBar.setLongDown();
            setTotal(1);
         }
      }

      protected function onAttrBag(param1:MoonEvent) : void
      {
         this.setStone(param1.data);
      }

      private function onUpdatePage(param1:int) : void
      {
         if(partItem)
         {
            if(propMessage.propBodys[1].prop)
            {
               partItem = RefineEquipManager.getIns().clacStrongExp(propMessage.propBodys[1].prop.ID,mcNumberBar.currentPage,partOrgItem,2000);
            }
            else
            {
               partItem = Unify.deepClone(partOrgItem);
            }
            if(itemVo)
            {
               addItemText(itemVo.clone);
               this.updateProgress();
            }
         }
      }

      private function addItemText(param1:ItemVo) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TextItem = null;
         _loc3_ = 0;
         while(_loc3_ < 2)
         {
            _loc2_ = textItems[_loc3_];
            _loc2_.setData(param1,partItem,_loc3_);
            _loc3_++;
         }
      }

      private function clearText() : void
      {
         txtMoney.text = "";
         txtTip.text = "";
         addItemText(null);
         this.setTotalGray(1,true);
      }

      protected function setbuttonIsGray(param1:Boolean) : void
      {
         buttonIsGray(getBtn("btn_submit"),param1);
      }

      public function setData(param1:Object) : void
      {
         this.data = param1;
         itemVo = new ItemVo(param1.id,1);
         removePropBodyAll(propMessage);
         clearText();
         if(itemVo == null)
         {
            return;
         }
         var _loc2_:PropBody = propMessage.propBodys[0];
         _loc2_.addPropByItemVo(itemVo);
         _loc2_.icon.visible = false;
         currPropBody = _loc2_;
         this.updatePartItem();
         addItemText(itemVo.clone);
         this.updateProgress();
         addPropBodyEvent(propMessage);
         attrBag.updateItem();
      }

      override protected function showTipsManager(param1:PropBody) : void
      {
         if(param1 != propMessage.propBodys[0])
         {
            TipsManager.getIns().ShowPropTips(param1.prop,param1,tipType);
         }
      }

      protected function updatePartItem() : void
      {
         partItem = RefineEquipManager.getIns().getPartItem(data.part,data.orvPart,ClickRoleHead.index);
         partOrgItem = Unify.deepClone(partItem);
      }

      override public function updateView() : void
      {
         attrBag.updateItem();
         this.updatePartItem();
         this.updateProgress();
         var _loc1_:int = Unify.getItemNumById(propMessage.propBodys[1].prop.ID);
         setTotal(_loc1_);
         addItemText(itemVo.clone);
         onClickPropHandler(propMessage.propBodys[1]);
      }

      override public function get targetPropId() : int
      {
         return propMessage.propBodys[1].prop.ID;
      }

      protected function backBuyFun() : void
      {
         this.showProp();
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

      public function setStone(param1:Object) : void
      {
         if(!propMessage.propBodys[0].prop)
         {
            this.alert(0,"请先放上灵珠");
            return;
         }
         var _loc3_:ItemVo = ItemVo(param1).clone;
         _loc3_.count = 1;
         var _loc2_:PropBody = propMessage.propBodys[1];
         _loc2_.addPropByItemVo(_loc3_);
         var _loc4_:int = RefineEquipManager.getIns().calcStrongMaxCount(_loc3_.id,partOrgItem,2000);
         this.addPBEvent(_loc2_);
         this.setTotalGray(_loc4_,false);
      }

      protected function updateProgress() : void
      {
         var _loc2_:String = null;
         var _loc4_:Equ2RefineExpVo = null;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         if(partItem)
         {
            _loc2_ = "200" + (partItem.lv + 1);
            _loc4_ = Unify.vo(_loc2_,"Equ2RefineExp");
            if(_loc4_)
            {
               _loc3_ = int(partItem.exp);
               _loc1_ = _loc4_.exp;
               progress.value = _loc3_ / _loc1_;
               progress.setText(_loc3_ + "/" + _loc1_);
            }
            else
            {
               progress.value = 1;
               progress.setText("满级");
               if(itemVo)
               {
                  textItems[1].setData(itemVo.clone,partItem,0);
               }
            }
            updateText(_loc4_);
         }
         else
         {
            progress.value = 0;
            progress.setText("");
         }
      }

      override protected function onClickPropHandler(param1:PropBody) : void
      {
         if(param1 == propMessage.propBodys[1])
         {
            TipsManager.getIns().removeTips();
            this.removePBEvent(param1);
            param1.removeProp();
            this.txtTip.text = "";
            this.setTotalGray(1,true);
         }
      }

      protected function setTotalGray(param1:int, param2:Boolean) : void
      {
         setTotal(param1);
         this.setbuttonIsGray(param2);
         if(param2)
         {
            this.updateProgress();
         }
      }

      protected function setTotal(param1:int) : void
      {
         mcNumberBar.totalPage = param1;
         mcNumberBar.reset();
      }

      override public function get param() : Object
      {
         var _loc5_:int = propMessage.propBodys[1].prop.ID;
         var _loc2_:int = mcNumberBar.currentPage;
         var _loc1_:int = ClickRoleHead.index;
         var _loc4_:String = this.data.part;
         var _loc3_:String = this.data.orvPart;
         return {
            "part":_loc4_,
            "orvPart":_loc3_,
            "itemId":_loc5_,
            "count":_loc2_,
            "index":_loc1_
         };
      }

      public function get hasProp() : Boolean
      {
         return propMessage.propBodys[1].hasProp;
      }

      protected function updateText(param1:Equ2RefineExpVo) : void
      {
         var _loc5_:PropBody = propMessage.propBodys[1];
         if(!_loc5_ || !_loc5_.prop)
         {
            textValues = [];
            return;
         }
         var _loc4_:String = _loc5_.prop.Name;
         var _loc3_:int = mcNumberBar.currentPage;
         var _loc7_:Number = param1 ? param1.spirit : 0;
         var _loc6_:Equ2RefineVo = Unify.vo(_loc5_.prop.ID,"Equ2Refine");
         var _loc2_:Number = _loc6_ ? _loc6_.exp * _loc3_ : 0;
         textValues = [_loc4_,_loc3_,_loc2_];
         txtTip.htmlText = Unify.tip(1297,textValues);
      }

      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.peachpit.aas3wdp.iterators.IIterator;
import com.ywxgame.models.manager.RefineEquipManager;
import flash.text.TextField;
import models.vo.players.ItemVo;
import models.vo.refine.Equ2RefineVo;
import modules.abc.AttrManager;
import modules.basic.BasicView;
import modules.utils.Unify;
import org.moon.TextManager;

class TextItem extends BasicView
{

   public var levelName:TextField;

   private var values:Array = [];

   private var valueAdds:Array = [];

   public function TextItem()
   {
      super();
      levelName = TextManager.createTextField(10,5,110,24,"center",16,6233605,false);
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

   public function setData(param1:ItemVo, param2:Object, param3:int) : void
   {
      var _loc5_:String = null;
      var _loc13_:Number = NaN;
      var _loc11_:Number = NaN;
      var _loc8_:TextField = null;
      var _loc6_:TextField = null;
      if(param1 == null)
      {
         removeTxt();
         return;
      }
      var _loc9_:int = 0;
      var _loc15_:int = 22;
      removeTxt();
      var _loc12_:int = 0;
      if(param2)
      {
         _loc12_ = int(param2.lv);
      }
      if(param3 == 1)
      {
         _loc12_++;
      }
      param1.level = _loc12_;
      var _loc10_:String = "200" + _loc12_;
      var _loc14_:Equ2RefineVo = Unify.vo(_loc10_,"Equ2Refine");
      levelName.text = "强化等级 Lv." + _loc12_;
      var _loc7_:Object = RefineEquipManager.getIns().getSpiritOrbAttrsSplit(param1.id,_loc12_);
      var _loc4_:IIterator = AttrManager.iterator;
      _loc4_.reset();
      while(_loc4_.hasNext())
      {
         _loc5_ = String(_loc4_.next());
         _loc13_ = Math.round(_loc7_.base[_loc5_]);
         _loc11_ = Number(_loc7_.add[_loc5_]);
         if(!isNaN(_loc13_))
         {
            if(!(_loc13_ == 0 && _loc11_ == 0))
            {
               _loc8_ = TextManager.createTextField(0,30 + _loc9_++ * _loc15_,140,_loc15_,"left",14,6233605,false);
               _loc6_ = TextManager.createTextField(0,30,140,_loc15_,"left",14,16724736,false);
               _loc8_.text = AttrManager.attributeToName(_loc5_) + ": " + _loc13_;
               _loc6_.text = "+" + _loc11_;
               _loc6_.x = _loc8_.width;
               _loc6_.y = _loc8_.y;
               this.addChild(_loc8_);
               this.addChild(_loc6_);
               values.push(_loc8_);
               valueAdds.push(_loc6_);
            }
         }
      }
   }
}
