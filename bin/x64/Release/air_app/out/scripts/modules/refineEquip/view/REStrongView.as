package modules.refineEquip.view
{
   import com.ywxgame.models.manager.RefineEquipManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.GameDataSystemData;
   import models.vo.players.ItemVo;
   import models.vo.refine.Equ2RefineExpVo;
   import models.vo.refine.Equ2RefineVo;
   import modules.systemSet.model.SystemVo;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McNumberBar;
   import org.moon.sun.McProgressBar;

   public class REStrongView extends REAbcView
   {

      private var txtMoney:TextField;

      private var txtTip:TextField;

      private var textItems:Vector.<TextItem> = new Vector.<TextItem>();

      private var itemIsEnough:Boolean;

      private var backFun:Function;

      public var btnCancel:SimpleButton;

      private var currPropBody:PropBody;

      private var money:int;

      protected var mcNumberBar:McNumberBar;

      protected var progress:McProgressBar;

      protected var partItem:Object;

      protected var partOrgItem:Object;

      protected var textValues:Array = [];

      protected var mcBtn:McMoreButton;

      public function REStrongView()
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
         txtTip = createTextField(170,470,372,22,"center",15);
         txtMoney = createTextField(167,470,372,22,"center",16,6233605,false);
         _loc4_ = 0;
         while(_loc4_ < 2)
         {
            _loc3_ = new TextItem();
            _loc3_.x = 180 + 210 * _loc4_;
            _loc3_.y = 240;
            this.addChild(_loc3_);
            textItems.push(_loc3_);
            _loc4_++;
         }
         onePageNum = 2;
         propMessage = createPropBodyMessage(0,0,onePageNum,onePageNum);
         LayoutManager.displayRankPart(propMessage.array,[1,1,0,0,322,108],[1,1,10,0,322,371]);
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
         this.setbuttonIsGray(true);
         this.createBtnCheck();
      }

      private function createBtnCheck() : void
      {
         this.createTitleText(178,83,173,"",1303,"left",15);
         mcBtn = this.createMcMoreButton("btn_gx");
         mcBtn.currentPage = 1 - GameDataSystemData.systemData.readSo().hideNewStrongRed;
      }

      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         mcBtn.currentPage = 1 - mcBtn.currentPage;
         var _loc2_:SystemVo = GameDataSystemData.systemData.readSo();
         _loc2_.setHideNewStrongRed(GameDataSystemData.systemData.readSo().hideNewStrongRed);
         GameDataSystemData.systemData.writeSo(_loc2_);
         Unify.sendNotification("UPDATE_RED");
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

      private function onUpdatePage(param1:int) : void
      {
         if(partItem)
         {
            if(propMessage.propBodys[1].prop)
            {
               partItem = RefineEquipManager.getIns().clacStrongExp(propMessage.propBodys[1].prop.ID,mcNumberBar.currentPage,partOrgItem,1000);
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

      public function get hasProp() : Boolean
      {
         return propMessage.propBodys[1].hasProp;
      }

      override protected function showProp() : void
      {
         removePropBodyAll(propMessage);
         clearText();
         if(itemVo == null)
         {
            return;
         }
         var _loc1_:PropBody = propMessage.propBodys[0];
         _loc1_.addPropByItemVo(itemVo);
         _loc1_.icon.visible = false;
         currPropBody = _loc1_;
         this.updatePartItem();
         addItemText(itemVo.clone);
         this.updateProgress();
         addPropBodyEvent(propMessage);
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
         partItem = RefineEquipManager.getIns().getPartItem(itemVo.part,null,itemVo.tempPos - 1);
         partOrgItem = Unify.deepClone(partItem);
      }

      override public function updateView() : void
      {
         this.updatePartItem();
         this.updateProgress();
         var _loc1_:int = Unify.getItemNumById(propMessage.propBodys[1].prop.ID);
         setTotal(_loc1_);
         addItemText(itemVo.clone);
         sendItem(propMessage.propBodys[1]);
      }

      override public function get targetPropId() : int
      {
         return propMessage.propBodys[1].prop.ID;
      }

      protected function backBuyFun() : void
      {
         this.showProp();
         this.backFun();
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

      public function checkIsMaxLevel() : Boolean
      {
         if(!partItem)
         {
            return false;
         }
         return Unify.vo("100" + (partItem.lv + 1),"Equ2RefineExp") == null;
      }

      public function get isMaxLevel() : Boolean
      {
         return this.checkIsMaxLevel();
      }

      public function get isNoSprite() : Boolean
      {
         return Unify.spirit < money;
      }

      public function setStone(param1:Object) : void
      {
         if(!propMessage.propBodys[0].prop)
         {
            this.alert(0,"请先放上装备");
            return;
         }
         if(isMaxLevel)
         {
            this.alert(0,"装备已经满级");
            return;
         }
         var _loc3_:ItemVo = ItemVo(param1).clone;
         _loc3_.count = 1;
         var _loc2_:PropBody = propMessage.propBodys[1];
         _loc2_.addPropByItemVo(_loc3_);
         var _loc4_:int = RefineEquipManager.getIns().calcStrongMaxCount(_loc3_.id,partOrgItem,1000);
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
            if(this.checkIsMaxLevel())
            {
               progress.value = 1;
               progress.setText("满级");
               if(itemVo)
               {
                  textItems[1].setData(itemVo.clone,partItem,0);
               }
               _loc2_ = "100" + partItem.lv;
               _loc4_ = Unify.vo(_loc2_,"Equ2RefineExp");
            }
            else
            {
               _loc2_ = "100" + (partItem.lv + 1);
               _loc4_ = Unify.vo(_loc2_,"Equ2RefineExp");
               if(_loc4_)
               {
                  _loc3_ = int(partItem.exp);
                  _loc1_ = _loc4_.exp;
                  progress.value = _loc3_ / _loc1_;
                  progress.setText(_loc3_ + "/" + _loc1_);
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

      override protected function sendItem(param1:PropBody) : void
      {
         var _loc2_:ItemVo = param1.prop.itemVo;
         if(_loc2_.entityId)
         {
            partItem = null;
            this.newDispatchEvent("event-click",_loc2_);
         }
         else
         {
            this.removePBEvent(param1);
            param1.removeProp();
            clearText();
         }
         this.setTotalGray(1,true);
      }

      protected function removeStone() : void
      {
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
         var _loc3_:int = propMessage.propBodys[1].prop.ID;
         var _loc2_:int = mcNumberBar.currentPage;
         var _loc1_:int = itemVo.tempPos - 1;
         return {
            "part":itemVo.part,
            "itemId":_loc3_,
            "count":_loc2_,
            "index":_loc1_
         };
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
         var _loc7_:Number = Number(partItem.spirit);
         var _loc6_:Equ2RefineVo = Unify.vo(_loc5_.prop.ID,"Equ2Refine");
         var _loc2_:Number = _loc6_ ? _loc6_.exp * _loc3_ : 0;
         textValues = [_loc4_,_loc3_,_loc7_,_loc2_];
         txtTip.htmlText = Unify.tip(1299,textValues);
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
      var _loc12_:Number = NaN;
      var _loc10_:Number = NaN;
      var _loc7_:TextField = null;
      var _loc6_:TextField = null;
      if(param1 == null)
      {
         removeTxt();
         return;
      }
      var _loc4_:IIterator = AttrManager.iterator;
      _loc4_.reset();
      var _loc8_:int = 0;
      var _loc14_:int = 22;
      removeTxt();
      var _loc11_:int = 0;
      if(param2)
      {
         _loc11_ = int(param2.lv);
      }
      if(param3 == 1)
      {
         _loc11_++;
      }
      param1.level = _loc11_;
      var _loc9_:String = "100" + _loc11_;
      var _loc13_:Equ2RefineVo = Unify.vo(_loc9_,"Equ2Refine");
      levelName.text = "强化等级 Lv." + _loc11_;
      while(_loc4_.hasNext())
      {
         _loc5_ = String(_loc4_.next());
         _loc12_ = Math.round(param1[_loc5_]);
         _loc10_ = param1.getLevelAdd(_loc5_);
         if(_loc12_ != 0 || _loc10_ != 0)
         {
            _loc7_ = TextManager.createTextField(0,30 + _loc8_++ * _loc14_,140,_loc14_,"left",14,6233605,false);
            _loc6_ = TextManager.createTextField(0,30,140,_loc14_,"left",14,16724736,false);
            _loc7_.text = AttrManager.attributeToName(_loc5_) + ": " + _loc12_;
            _loc6_.text = "+" + _loc10_;
            _loc6_.x = _loc7_.width;
            _loc6_.y = _loc7_.y;
            this.addChild(_loc7_);
            this.addChild(_loc6_);
            values.push(_loc7_);
            valueAdds.push(_loc6_);
         }
      }
   }
}
