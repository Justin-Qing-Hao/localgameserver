package modules.stove.view
{
   import com.ywxgame.face.IData;
   import com.ywxgame.face.IUpdate;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.StoveManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.VipModelManager;
   import models.vo.module.ComposeLevelVo;
   import models.vo.module.ComposeVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import modules.abc.TextAttrManager;
   import modules.basic.BasicView;
   import modules.utils.DisplayObjectTips;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class StoveMakeView extends BasicView implements IData, IUpdate
   {
      
      private var mcProgress:McProgressBar;
      
      private var tm:TextAttrManager;
      
      private var txtLevel:TextField;
      
      private var txtPro:TextField;
      
      private var txtMain:TextField;
      
      private var txtSpecial:TextField;
      
      private var txtExp:TextField;
      
      private var comVo:ComposeVo;
      
      private var comLevVo:ComposeLevelVo;
      
      private var propMessageTarget:PropMessage;
      
      private var propBodys:Array = [];
      
      private var propBodyMain:PropBody;
      
      private var propBodySpecial:PropBody;
      
      private var propBodyItem:PropBody;
      
      private var positions:Array = new Array(163,128,92,60,22);
      
      private var _itemVo:ItemVo;
      
      private var _hasCan:Boolean;
      
      private var level:int;
      
      public var index:int;
      
      private var doTips:DisplayObjectTips;
      
      private var btnAdd:SimpleButton;
      
      private var btnGoGets:Array = [];
      
      public var targetIdNums:Array = [];
      
      public function StoveMakeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         level = StoveManager.getIns().level;
         mainPanel = addMovieClipAt("makePanel");
         setPosition(178,110);
         super.render();
         mcProgress = getMcProgress(mainPanel["progress"]);
         createPropBody();
         txtLevel = createTextField(88,0,124,26,"left",18,6233605);
         txtPro = createTextField(157,29,56,20,"left",14,6233605);
         txtMain = createTextField(131,312,120,26,"center",18,0);
         txtSpecial = createTextField(281,312,120,26,"center",18,0);
         txtExp = createTextField(60,433,263,26,"center",18,6233605);
         createBtnAdd();
         updateItem();
         createVipTips();
      }
      
      private function createBtnAdd() : void
      {
         btnAdd = MaterialManager.getIns().getSimpleButton("btn_add");
         mainPanel.addChild(btnAdd);
         btnAdd.x = 300;
         btnAdd.y = 28;
         btnAdd.addEventListener("click",onClickAdd);
         btnAdd.addEventListener("mouseOver",onClickAdd);
      }
      
      private function onClickAdd(param1:MouseEvent) : void
      {
         var tips:String;
         var e:MouseEvent = param1;
         var exp:int = comLevVo.exp - StoveManager.getIns().exp;
         var ticket:int = CommonConfig.composeExpTicket * exp;
         if(e.type == "mouseOver")
         {
            tips = ItemVoManager.getIns().getTipReplace(444,ticket);
            TipsManager.getIns().showSimple(tips,btnAdd);
         }
         else
         {
            TipsManager.getIns().removeTips();
            tips = ItemVoManager.getIns().getTipReplaces(445,[ticket,exp]);
            againSure(0,tips).backFunction = (function():*
            {
               var back:Function;
               return back = function():void
               {
                  newDispatchEvent("STOVE_ADD_EXP");
               };
            })();
         }
      }
      
      private function createVipTips() : void
      {
         var _loc3_:Number = VipModelManager.getIns().getCountByLevel(comLevVo.vipSuccRate);
         var _loc5_:Number = VipModelManager.getIns().getCountByLevel(comLevVo.vipSpecialRate);
         var _loc6_:String = String(_loc3_ + 1);
         var _loc4_:String = String(_loc5_ + 1);
         var _loc2_:String = String(VipModelManager.getIns().vipVo.composeExpBate + 1);
         var _loc1_:String = ItemVoManager.getIns().getTipIdAndReplaces(247,"num",[VipModelManager.getIns().vipLevel,_loc6_,_loc4_,_loc2_]);
         doTips = new DisplayObjectTips();
         doTips.addEvent(mainPanel["vipIcon"],0,_loc1_);
      }
      
      private function createPropBody() : void
      {
         var _loc8_:int = 0;
         var _loc2_:PropBody = null;
         var _loc1_:SimpleButton = null;
         var _loc5_:Bitmap = null;
         var _loc6_:MovieClip = null;
         var _loc7_:TextField = null;
         var _loc3_:int = 22;
         var _loc4_:int = 97;
         propMessage = createPropBodyMessage(_loc3_,_loc4_,5,5,13,13);
         btnGoGets = [];
         _loc8_ = 0;
         while(_loc8_ < propMessage.propBodys.length)
         {
            _loc2_ = propMessage.propBodys[_loc8_];
            _loc2_.addEquipName("材料");
            propBodys.push(_loc2_);
            _loc1_ = this.getBtn("btnGoGet" + (_loc8_ + 1));
            propMessage.addChild(_loc1_);
            btnGoGets.push(_loc1_);
            _loc8_++;
         }
         _loc3_ = 22;
         _loc4_ = 240;
         propMessageTarget = createPropBodyMessage(_loc3_,_loc4_,3,3,81,81);
         _loc8_ = 0;
         while(_loc8_ < propMessageTarget.propBodys.length)
         {
            _loc2_ = propMessageTarget.propBodys[_loc8_];
            if(_loc8_ == 0)
            {
               propBodyItem = _loc2_;
            }
            else if(_loc8_ == 1)
            {
               propBodyMain = _loc2_;
            }
            else
            {
               propBodySpecial = _loc2_;
            }
            if(_loc8_ == 0 || _loc8_ == 2)
            {
               _loc5_ = getBitmap("bodypropBg");
               _loc2_.parent.addChildAt(_loc5_,0);
               _loc5_.x = _loc2_.x - 6;
               _loc5_.y = _loc2_.y - 6;
               _loc2_.data.bg = _loc5_;
            }
            if(_loc8_ == 1 || _loc8_ == 2)
            {
               _loc6_ = getMovieClip("label");
               _loc6_.gotoAndStop(3 - _loc8_);
               _loc2_.parent.addChild(_loc6_);
               _loc6_.x = _loc2_.x - 15;
               _loc6_.y = _loc2_.y;
               _loc2_.data.label = _loc6_;
            }
            if(_loc8_ == 0)
            {
               _loc7_ = TextManager.createTextMultiline(0,0,50,50,16,14995392);
               _loc7_.text = "添加道具";
               _loc2_.addIcon(_loc7_,12,8);
            }
            _loc8_++;
         }
      }
      
      public function removeData() : void
      {
         if(mainPanel)
         {
            buttonIsGray(mainPanel["btn_submit"],true);
         }
         if(propMessage)
         {
            removePropBodyAll(propMessage);
            removePropBodyAll(propMessageTarget);
         }
      }
      
      public function setData(param1:Object) : void
      {
         if(mainPanel)
         {
            buttonIsGray(mainPanel["btn_submit"],false);
         }
         comVo = ItemVoManager.getIns().getConfigVoById(param1.id,"Compose") as ComposeVo;
         setDataUpdate();
         onSendMessage();
      }
      
      private function setDataUpdate() : void
      {
         var _loc4_:Vector.<ConsumeVo> = undefined;
         var _loc6_:int = 0;
         var _loc5_:ConsumeVo = null;
         var _loc1_:PropBody = null;
         var _loc3_:ItemVo = null;
         _hasCan = false;
         var _loc2_:int = 0;
         if(propBodys.length > 0)
         {
            removePropBodyAll(propMessage);
            removePropBodyAll(propMessageTarget);
            _loc4_ = ConsumeManager.getIns().getShowValues(comVo);
            Unify.hide(propBodys);
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc5_ = _loc4_[_loc6_];
               _loc1_ = propBodys[_loc6_];
               _loc3_ = new ItemVo();
               _loc3_.setItemIdNum(_loc5_.id);
               _loc1_.addPropByItemVo(_loc3_);
               _loc1_.visible = true;
               _loc1_.icon.visible = false;
               _loc1_.addFenShu(_loc5_.numFormat,_loc5_.colorItem);
               if(_loc5_.hasItem)
               {
                  _loc2_++;
               }
               _loc6_++;
            }
            if(_loc2_ == _loc4_.length)
            {
               _hasCan = true;
            }
            index = _loc4_.length;
            propMessage.x = positions[index - 1];
            if(comVo.joinId == "-1")
            {
               Unify.hide(propBodyItem,propBodyItem.data.bg);
            }
            else
            {
               Unify.show(propBodyItem,propBodyItem.data.bg);
            }
            _loc3_ = new ItemVo();
            _loc3_.setItemIdNum(comVo.targetId);
            propBodyMain.addPropByItemVo(_loc3_);
            if(comVo.specialPropId == -1)
            {
               Unify.hide(propBodySpecial,propBodySpecial.data.bg,propBodySpecial.data.label);
            }
            else
            {
               Unify.show(propBodySpecial,propBodySpecial.data.bg,propBodySpecial.data.label);
               _loc3_ = new ItemVo();
               _loc3_.setItemIdNum(comVo.specialPropId);
               propBodySpecial.addPropByItemVo(_loc3_);
            }
            addPropEvent();
            countRate();
            checkBtnGets();
         }
      }
      
      private function checkBtnGets() : void
      {
         var _loc6_:int = 0;
         var _loc4_:PropBody = null;
         var _loc1_:int = 0;
         var _loc3_:SimpleButton = null;
         var _loc5_:Array = null;
         var _loc2_:int = 0;
         targetIdNums = [];
         Unify.hide(btnGoGets);
         _loc6_ = 0;
         while(_loc6_ < 5)
         {
            _loc4_ = propMessage.propBodys[_loc6_];
            if(_loc4_.visible)
            {
               _loc1_ = _loc4_.prop.ID;
               if(Unify.vo(_loc1_,"PropExchange"))
               {
                  _loc3_ = btnGoGets[_loc6_];
                  _loc3_.x = _loc4_.x + 1;
                  _loc3_.y = _loc4_.y + 65;
                  _loc3_.visible = true;
                  _loc5_ = _loc4_.getNumTxtString().split("/");
                  _loc2_ = Number(_loc5_[1]) - Number(_loc5_[0]);
                  targetIdNums[_loc6_] = {
                     "num":_loc2_,
                     "id":_loc1_
                  };
                  _loc3_.visible = _loc2_ > 0;
               }
            }
            _loc6_++;
         }
      }
      
      private function countRate() : void
      {
         txtMain.text = succeedRate(1);
         txtSpecial.text = succeedRate(2);
         txtExp.text = succeedRate(3);
      }
      
      public function updateItem() : void
      {
         updateText();
         setDataUpdate();
      }
      
      private function get isMaxLevel() : Boolean
      {
         level = StoveManager.getIns().level;
         var _loc1_:Array = ItemVoManager.getIns().getConfigVosByKey("ComposeLevel");
         Unify.arraySortByParam(_loc1_,"id");
         if(CommonConfig.composeLevelMax == level)
         {
            comLevVo = ItemVoManager.getIns().getConfigVoById(level,"ComposeLevel") as ComposeLevelVo;
            if(StoveManager.getIns().exp >= comLevVo.exp)
            {
               return true;
            }
            return false;
         }
         return false;
      }
      
      public function updateText() : void
      {
         if(level != StoveManager.getIns().level)
         {
            this.newDispatchEvent("STOVE_LEVEL_UPDATE");
         }
         level = StoveManager.getIns().level;
         comLevVo = ItemVoManager.getIns().getConfigVoById(level,"ComposeLevel") as ComposeLevelVo;
         txtLevel.text = comLevVo.name;
         var _loc2_:Number = StoveManager.getIns().exp / comLevVo.exp;
         mcProgress.value = _loc2_;
         txtPro.text = StoveManager.getIns().exp + "/" + comLevVo.exp;
         var _loc1_:Boolean = level == CommonConfig.composeLevelMax;
         btnAdd.visible = !_loc1_;
         if(_loc1_)
         {
            txtPro.text = "已满级";
            mcProgress.value = 1;
         }
         if(tm)
         {
            tm.dispose();
            tm = null;
         }
         tm = new TextAttrManager(this);
         tm.createRect(85,0,50,0,25,0,comLevVo.describe);
         if(_loc1_ == true)
         {
            mcProgress.value = 1;
            txtPro.text = "满级";
         }
      }
      
      private function addPropEvent() : void
      {
         addPropBodyEvent(propMessage);
         addPropBodyEvent(propMessageTarget);
      }
      
      private function succeedRate(param1:int) : String
      {
         var _loc16_:String = null;
         var _loc7_:PropVo = null;
         var _loc5_:Array = null;
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc11_:String = null;
         var _loc8_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc19_:int = StoveManager.getIns().level - comVo.composeLevel;
         _loc19_ = _loc19_ >= 0 ? _loc19_ : 0;
         var _loc18_:Number = Number(_loc19_ > 1 ? 0 : CommonConfig.composeEXPindex.split(";")[_loc19_]);
         var _loc9_:Number = comVo.composeEXP;
         var _loc20_:Number = comVo.succRate;
         var _loc17_:Number = comVo.specialRate;
         var _loc13_:Number = comLevVo.succRate;
         var _loc12_:Number = comLevVo.specialRate;
         var _loc14_:Number = VipModelManager.getIns().getCountByLevel(comLevVo.vipSuccRate);
         var _loc2_:Number = VipModelManager.getIns().getCountByLevel(comLevVo.vipSpecialRate);
         var _loc10_:Number = 0;
         var _loc3_:Number = 0;
         if(propBodyItem.hasProp)
         {
            _loc7_ = propBodyItem.prop.propVo;
            _loc5_ = _loc7_.attributeV1.split(";");
            _loc4_ = _loc7_.attributeV2.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               if(_loc5_[_loc6_] == "succRate")
               {
                  _loc10_ = Number(_loc4_[_loc6_]);
               }
               else if(_loc5_[_loc6_] == "specialRate")
               {
                  _loc3_ = Number(_loc4_[_loc6_]);
               }
               _loc6_++;
            }
         }
         if(comVo.isBonus == 0)
         {
            _loc13_ = 0;
            _loc12_ = 0;
            _loc14_ = 0;
            _loc2_ = 0;
         }
         if(param1 == 1)
         {
            _loc16_ = "成功率：" + int(_loc20_ * (1 + _loc13_ + _loc10_ + _loc14_) * 100) + "%";
         }
         else if(param1 == 2)
         {
            _loc16_ = "特殊率：" + int(_loc17_ * (1 + _loc12_ + _loc3_ + _loc2_) * 100) + "%";
            if(propBodySpecial.visible == false)
            {
               _loc16_ = "";
            }
         }
         else if(param1 == 3)
         {
            _loc11_ = CommonConfig.composeLevel.split(";")[comVo.composeLevel];
            _loc8_ = int(_loc9_ * _loc18_);
            _loc16_ = ItemVoManager.getIns().getTipReplaces(516,[_loc11_,_loc8_]);
            _loc15_ = VipModelManager.getIns().vipVo.composeExpBate;
            if(_loc15_ > 0)
            {
               _loc16_ += "+" + Math.floor(_loc15_ * _loc8_);
            }
         }
         return _loc16_;
      }
      
      public function get composeVo() : ComposeVo
      {
         return comVo;
      }
      
      public function get itemVo() : ItemVo
      {
         return _itemVo;
      }
      
      public function set itemVo(param1:ItemVo) : void
      {
         removePropBodyItem();
         _itemVo = param1;
         if(param1)
         {
            propBodyItem.addPropByItemVo(param1);
            propBodyItem.addEvent();
            propBodyItem.newAddEventListener("click",onMousePropHandler);
            propBodyItem.newAddEventListener("mouseOver",onMousePropHandler);
            Unify.hide(propBodyItem.icon);
            countRate();
         }
      }
      
      private function removePropBodyItem() : void
      {
         propBodyItem.removeProp();
         Unify.show(propBodyItem.icon);
         propBodyItem.removeEvent();
         propBodyItem.newRemoveEventListener("click",onMousePropHandler);
         propBodyItem.newRemoveEventListener("mouseOver",onMousePropHandler);
         onSendMessage();
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_ == propBodyItem && param1.type == "click")
         {
            TipsManager.getIns().removeTips();
            onSendMessage();
         }
      }
      
      private function onSendMessage() : void
      {
         if(itemVo)
         {
            this.newDispatchEvent("event-click",itemVo);
            propBodyItem.removeProp();
            _itemVo = null;
            countRate();
         }
      }
      
      public function get data() : Object
      {
         var _loc1_:Object = {"composeId":comVo.id};
         if(itemVo)
         {
            _loc1_.joinItem = itemVo.id;
         }
         return _loc1_;
      }
      
      public function get comConfiyVo() : ComposeVo
      {
         return comVo;
      }
      
      override public function dispose() : void
      {
         onSendMessage();
         mcProgress = null;
         txtLevel = null;
         txtPro = null;
         txtMain = null;
         txtSpecial = null;
         txtExp = null;
         comVo = null;
         comLevVo = null;
         propMessageTarget = null;
         propBodys = null;
         propBodyMain = null;
         propBodySpecial = null;
         propBodyItem = null;
         positions = null;
         _itemVo = null;
         if(doTips)
         {
            doTips.dispose();
            doTips = null;
         }
         if(btnAdd)
         {
            btnAdd.removeEventListener("click",onClickAdd);
            btnAdd.removeEventListener("mouseOver",onClickAdd);
            btnAdd = null;
         }
         super.dispose();
      }
      
      public function get hasCan() : Boolean
      {
         return _hasCan;
      }
   }
}

