package modules.fashion.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.TipsStageMove;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ConsumeConfigVo;
   import models.vo.module.FashionInheritNewVo;
   import models.vo.module.FashionVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class FashionExtendsView extends FashionCompoundView
   {
      
      private var txtProperty:TextField;
      
      private var propFasion:PropBody;
      
      private var propBody:PropBody;
      
      private var consumeVo:ConsumeVo;
      
      private var btn1:McMoreButton;
      
      private var btn2:McMoreButton;
      
      private var selects:Array = [0,0];
      
      private var btnSubmit:SimpleButton;
      
      private var txtBottom:TextField;
      
      public function FashionExtendsView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         panelName = "extendsPanel";
      }
      
      override protected function createView() : void
      {
         var _loc1_:TextField = createTextField(169,238,367,23,"center",16,12683621);
         _loc1_.text = "点击选择右侧的时装进行传承，只能选择同一部位";
         txtBottom = TextManager.createTextMultiline(160,485,390,55,16,15553536);
         this.addChild(txtBottom);
         txtBottom.text = ItemVoManager.getIns().getTipsContentById(331);
         txtProperty = TextManager.createTextMultiline(298,386,108,70,16);
         this.addChild(txtProperty);
         onePageNum = 2;
         propMessage = createPropBodyMessage(250,330,onePageNum,onePageNum,85);
         propFasion = propMessage.propBodys[0];
         propBody = propMessage.propBodys[1];
         propFasion.addEquipName("时装");
         propBody.addEquipName("道具");
         itemCurr = new FashionAItem(mainPanel["prop1"]);
         itemBack = new FashionAItem(mainPanel["prop2"],true);
         itemBack.isSelfRemove = false;
         addEvent();
         btn1 = this.createMcMoreButton("btn_1");
         btn2 = this.createMcMoreButton("btn_2");
         btn1.buttonmc.addChild(this.createTitleText(26,1,87,"合成值传承",0,"left",16));
         btn2.buttonmc.addChild(this.createTitleText(26,1,87,"有效期传承",0,"left",16));
         TipsStageMove.getIns().initStageMoveEvent(this,this.stage);
         TipsStageMove.getIns().addEvent(TipsStageMove.getIns().getDisplayRect(btn1.buttonmc),1,415);
         TipsStageMove.getIns().addEvent(TipsStageMove.getIns().getDisplayRect(btn2.buttonmc),2,414);
         btnSubmit = getBtn("btnSubmit");
         this.initMcMoreButton();
      }
      
      protected function initMcMoreButton() : void
      {
         var _loc1_:McMoreButton = null;
         if(btn1)
         {
            if(btn1.currentPage == 1)
            {
               _loc1_ = btn1;
            }
            btn1.currentPage = btn2.currentPage = 0;
            selects.length = 0;
            buttonIsGray(btnSubmit,true);
            if(_loc1_)
            {
               this.setExpValue(_loc1_);
            }
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var originalVo:FashionVo;
         var e:MoonEvent = param1;
         var doBtn:* = function():void
         {
            btn.currentPage = 1 - btn.currentPage;
            selects[0] = btn1.currentPage == 0 ? 0 : 1;
            selects[1] = btn2.currentPage == 0 ? 0 : 2;
            var _loc1_:int = 331;
            if(btn1.currentPage == 0 && btn2.currentPage == 1)
            {
               _loc1_ = 408;
            }
            else if(btn1.currentPage == 1 && btn2.currentPage == 1)
            {
               _loc1_ = 409;
            }
            txtBottom.text = ItemVoManager.getIns().getTipsContentById(_loc1_);
            setExpValue(btn);
            setTime();
            updateProp();
         };
         var btn:McMoreButton = e.currentTarget as McMoreButton;
         if(propFasion.hasProp)
         {
            if(btn.currentPage == 1)
            {
               doBtn();
               return;
            }
            if(btn == btn2)
            {
               if(propFasion.prop.itemVo.configVo.fashionGrade != itemBack.itemVo.configVo.fashionGrade)
               {
                  alert(758);
                  return;
               }
               if(propFasion.prop.itemVo.expiredTime == -1)
               {
                  if(itemBack.itemVo.expiredTime == -1)
                  {
                     alert(0,"已经是永久时装不用再传承");
                     return;
                  }
                  doBtn();
               }
               else
               {
                  alert(0,"只能传承永久有效期");
               }
            }
            else
            {
               if(itemBack.calcLevel(itemVo))
               {
                  alert(0,"时装等级不可超过最高限制");
                  return;
               }
               originalVo = ItemVoManager.getIns().getConfigVoById(propFasion.prop.fashionVo.originalFashionId) as FashionVo;
               if(itemVo.exp - originalVo.fashionExp > 0)
               {
                  doBtn();
               }
               else
               {
                  alert(0,"该时装没有额外合成值!");
               }
            }
         }
         else
         {
            alert(0,"请先放上需要传承的时装");
         }
      }
      
      private function setExpValue(param1:McMoreButton) : void
      {
         if(param1 == btn1)
         {
            setExp(itemVo,param1.currentPage);
         }
      }
      
      private function setTime() : void
      {
         if(btn2.currentPage == 1)
         {
            itemBack.itemVo.expiredTime = itemVo.expiredTime;
         }
         else
         {
            itemBack.itemVo.expiredTime = itemBack.recordTime;
         }
      }
      
      override protected function updateByItemBack() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         if(itemBack.itemVo == null)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = propMessage.propBodys[_loc2_];
               if(_loc1_.prop)
               {
                  if(_loc1_.prop.itemVo.entityId)
                  {
                     this.newDispatchEvent("event-click",_loc1_.prop.itemVo);
                  }
               }
               _loc2_++;
            }
            removePropBodyAll(propMessage);
         }
         updateProp();
         this.initMcMoreButton();
      }
      
      private function countExp(param1:FashionAItem) : int
      {
         var _loc3_:int = param1.itemVo.exp;
         var _loc2_:Number = param1.fashionVo.originalFashionId;
         var _loc4_:FashionVo = ItemVoManager.getIns().getConfigVoById(_loc2_,"Fashion") as FashionVo;
         return int(_loc3_ - _loc4_.fashionExp);
      }
      
      override protected function addPropToPropMessage(param1:ItemVo) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         removePropBodyEvent(propMessage);
         _loc3_ = 0;
         while(_loc3_ < propMessage.propBodys.length)
         {
            _loc2_ = propMessage.propBodys[_loc3_];
            if(_loc2_.prop == null)
            {
               param1.count = 0;
               _loc2_.addPropByItemVo(param1);
               break;
            }
            _loc3_++;
         }
         updateProp();
         addPropBodyEvent(propMessage);
      }
      
      private function updateProp() : void
      {
         var _loc1_:int = 0;
         var _loc8_:FashionInheritNewVo = null;
         var _loc2_:int = 0;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:ConsumeConfigVo = null;
         var _loc6_:ItemVo = null;
         propBody.removeEvent();
         propBody.removeProp();
         propBody.icon.visible = true;
         if(propFasion.prop && propFasion.prop.itemVo)
         {
            if(btn1.currentPage == 0 && btn1.currentPage == btn2.currentPage)
            {
               buttonIsGray(btnSubmit,true);
               return;
            }
            buttonIsGray(btnSubmit,false);
            _loc1_ = int(itemCurr.fashionVo.fashionGrade.substr(5,1));
            _loc8_ = ItemVoManager.getIns().getConfigVoById(_loc1_,"FashionInheritNew") as FashionInheritNewVo;
            _loc2_ = Unify.getArrayValueByCount(selects,selects.length);
            _loc5_ = _loc8_.consumeId.split(";");
            if(_loc2_ != 3)
            {
               consumeVo = ConsumeManager.getIns().getConsumeVoByConfigId(_loc5_[_loc2_ - 1]);
            }
            else
            {
               _loc4_ = 0;
               _loc7_ = 0;
               while(_loc7_ < _loc5_.length)
               {
                  _loc3_ = ItemVoManager.getIns().getConfigVoById(_loc5_[_loc7_],"ConsumeConfig") as ConsumeConfigVo;
                  _loc4_ += int(_loc3_.consume_count);
                  _loc7_++;
               }
               consumeVo = ConsumeManager.getIns().getConsumeVoById(int(_loc3_.consume_subType),_loc4_);
            }
            _loc1_ = consumeVo.id;
            _loc6_ = new ItemVo();
            _loc6_.setItemIdNum(_loc1_,0);
            propBody.addPropByItemVo(_loc6_);
            propBody.addFenShu(consumeVo.numFormat,consumeVo.colorItem);
            removePropBodyEvent(propMessage);
            addPropBodyEvent(propMessage);
         }
      }
      
      private function checkSaveItemVo(param1:FashionAItem, param2:ItemVo) : void
      {
         if(param1.itemVo && param1.itemVo.entityId == param2.entityId)
         {
            param1.clearData();
         }
      }
      
      override public function update() : void
      {
         itemCurr.clearData();
         itemBack.clearData();
         this.initMcMoreButton();
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
         }
         else if(_loc2_.prop.itemVo.entityId)
         {
            this.newDispatchEvent("event-click",_loc2_.prop.itemVo);
            TipsManager.getIns().removeTips();
            _loc2_.removeEvent();
            _loc2_.removeProp();
            _loc2_.icon.visible = true;
            updateProp();
            this.initMcMoreButton();
            this.setTime();
         }
      }
      
      override public function clearReturnData() : void
      {
         this.newDispatchEvent("event-click",propFasion.prop.itemVo);
         removePropBodyAll(propMessage);
      }
      
      override public function get hasEmpty() : Boolean
      {
         var _loc1_:PropBody = propMessage.propBodys[0];
         if(_loc1_.prop == null)
         {
            return true;
         }
         return false;
      }
      
      override public function clearData() : void
      {
         super.clearData();
         this.initMcMoreButton();
      }
      
      override public function get hasParam() : Boolean
      {
         if(!itemCurr.itemVo)
         {
            alert(0,"请先放上时装");
            return false;
         }
         if(!propFasion.prop)
         {
            alert(0,"请放上用于传承的时装");
            return false;
         }
         if(consumeVo)
         {
            if(!consumeVo.hasItem)
            {
               alert(0,"道具不足");
               return false;
            }
         }
         if(selects.length == 0)
         {
            alert(0,"至少选择一种方式传承");
            return false;
         }
         return true;
      }
      
      override public function get param() : Object
      {
         return {
            "entityId":itemCurr.itemVo.entityId,
            "srcEntityId":propFasion.prop.itemVo.entityId,
            "type":selects
         };
      }
      
      override public function dispose() : void
      {
         TipsStageMove.getIns().dispose();
         super.dispose();
      }
   }
}

