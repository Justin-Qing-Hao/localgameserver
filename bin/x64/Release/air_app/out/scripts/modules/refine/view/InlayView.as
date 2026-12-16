package modules.refine.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
   import models.vo.refine.EquExtractVo;
   import modules.basic.BasicHelp;
   import modules.utils.ItemAgainSure;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class InlayView extends AbcRefineView
   {
      
      private var txtLevel:TextField;
      
      private var txtAttr:TextField;
      
      private var btn1:SimpleButton;
      
      private var btn2:SimpleButton;
      
      private var btn_yjxx:SimpleButton;
      
      private var propEquip:PropBody;
      
      private var lockFrame:int = 7;
      
      private var holes:Array = [];
      
      private var arrowName:String = "arrow";
      
      private var againView:ItemAgainSure;
      
      public function InlayView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("inlayPanel");
         super.render();
         onePageNum = 7;
         propMessage = createPropBodyMessage(0,0,onePageNum,onePageNum);
         setPosition();
         txtLevel = this.createTextField(300,451,180,23,"left",18,16776960,true);
         txtAttr = this.createTextField(288,484,180,23,"left",17);
         btn1 = this.getBtn("btn1");
         btn2 = this.getBtn("btn2");
         btn_yjxx = this.getBtn("btn_yjxx");
         this.hides(["btn1","btn2","btn_yjxx"]);
         againView = new ItemAgainSure();
         againView.newAddEventListener("event-click",onSure);
         help = new BasicHelp(mainPanel);
         help.tip.addDisplayEvent("btn_yjxx",961);
      }
      
      private function showAgainSure(param1:PropBody) : void
      {
         this.addChild(againView);
         var _loc3_:int = int(MovieClip(param1.icon).currentFrame);
         var _loc4_:String = ItemVoManager.getIns().getTipIdAndReplaces(298,"num",[_loc3_,_loc3_ + 1]);
         var _loc5_:Object = ItemVoManager.getIns().getConfigVoById(_loc3_,"GemPunch");
         var _loc2_:int = int(_loc5_.consume_subType);
         var _loc6_:String = ItemVoManager.getIns().getPropName(_loc2_);
         _loc4_ = _loc4_.replace("name",_loc6_);
         againView.setData({
            "itemId":_loc2_,
            "tips":_loc4_,
            "count":getBagItemNum(_loc2_)
         });
      }
      
      private function onSure(param1:MoonEvent) : void
      {
         if(param1.data)
         {
            this.newDispatchEvent("change",againView.param,2);
         }
         againView.removeFromParent();
      }
      
      private function setPosition() : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc13_:MovieClip = null;
         var _loc9_:PropBody = propMessage.propBodys[0];
         var _loc1_:int = onePageNum - 1;
         var _loc5_:int = 324;
         var _loc3_:int = 230;
         var _loc12_:int = 125;
         _loc9_.setPosition(_loc5_,_loc3_);
         _loc9_.addEquipName("装备");
         propEquip = _loc9_;
         var _loc11_:Number = 6.283185307179586;
         var _loc6_:Number = 2.617993877991494;
         var _loc10_:Array = [];
         var _loc2_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc1_)
         {
            _loc7_ = _loc8_ + 1;
            _loc4_ = getMovieClip("gemStone");
            _loc4_.gotoAndStop(lockFrame);
            _loc9_ = propMessage.propBodys[_loc7_];
            _loc9_.addIcon(_loc4_,4,4);
            _loc9_.data = _loc7_;
            _loc10_.push(_loc9_);
            _loc13_ = mainPanel["stoneBg" + _loc7_];
            _loc2_.push(_loc13_);
            _loc8_++;
         }
         LayoutManager.displayCircle(_loc10_,_loc5_,_loc3_,_loc12_,_loc11_,_loc6_);
         LayoutManager.displayCircle(_loc2_,_loc5_,_loc3_,_loc12_,_loc11_,_loc6_,-10,-10);
      }
      
      override protected function showProp() : void
      {
         var _loc4_:PropBody = null;
         var _loc11_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc6_:MovieClip = null;
         var _loc7_:ItemVo = null;
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:EquExtractVo = null;
         var _loc8_:int = 0;
         removePropBodyAll(propMessage);
         var _loc12_:Boolean = itemVo && Unify.hasVo(itemVo.configVo.equExtractId,"EquExtract");
         Unify.hideShowNum([txtLevel,txtAttr,btn1,btn2],_loc12_);
         Unify.hideShowNum([btn_yjxx],itemVo);
         if(itemVo == null)
         {
            return;
         }
         propEquip.addPropByItemVo(itemVo);
         propEquip.icon.visible = false;
         if(propEquip.prop.equipmentVo.hole != "-1")
         {
            holes = propEquip.prop.equipmentVo.hole.split(";");
            _loc11_ = 0;
            while(_loc11_ < holes.length)
            {
               _loc4_ = propMessage.propBodys[_loc11_ + 1];
               _loc2_ = int(holes[_loc11_]);
               _loc5_ = int(propEquip.prop.itemVo.gemHole[_loc11_]);
               _loc2_ = _loc5_ > _loc2_ ? _loc5_ : _loc2_;
               holes.splice(_loc11_,1,_loc2_);
               _loc1_ = MovieClip(_loc4_.icon);
               _loc1_.name = "";
               _loc1_.gotoAndStop(_loc2_);
               if(_loc1_.getChildByName(arrowName))
               {
                  _loc1_.removeChild(_loc1_.getChildByName(arrowName));
               }
               if(ItemVoManager.getIns().hasConfigVoById(_loc2_,"GemPunch"))
               {
                  _loc6_ = getMovieClip("upgradeGemArrow");
                  _loc6_.x = 13;
                  _loc6_.y = 11;
                  _loc6_.stop();
                  _loc6_.name = arrowName;
                  _loc1_.addChild(_loc6_);
                  _loc1_.name = _loc6_.name;
               }
               _loc11_++;
            }
         }
         _loc11_ = 0;
         while(_loc11_ < itemVo.inlayInfo.length)
         {
            _loc7_ = itemVo.inlayInfo[_loc11_];
            _loc10_ = _loc7_.pos + 1;
            _loc4_ = propMessage.propBodys[_loc10_];
            _loc4_.addPropByItemVo(_loc7_);
            _loc4_.icon.visible = false;
            _loc11_++;
         }
         addPropBodyEvent(propMessage);
         if(txtLevel.visible)
         {
            _loc3_ = int(itemVo.extract.level || 0);
            _loc9_ = Unify.vo(itemVo.configVo.equExtractId,"EquExtract");
            _loc8_ = Math.round(Number(_loc9_.atk[_loc3_]) * 100);
            txtLevel.text = "精炼等级：" + _loc3_;
            txtAttr.text = "所有宝石加成" + _loc8_ + "%";
         }
      }
      
      override protected function removePropBodyAll(param1:PropMessage) : void
      {
         var _loc2_:PropBody = null;
         var _loc4_:int = 0;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            _loc2_.removeEvent();
            _loc2_.icon.visible = true;
            if(_loc4_ != 0)
            {
               MovieClip(_loc2_.icon).gotoAndStop(lockFrame);
            }
            _loc2_.newRemoveEventListener("click",onMousePropHandler);
            _loc2_.newRemoveEventListener("mouseOver",onMousePropHandler);
            _loc4_++;
         }
         param1.removePropAll();
      }
      
      override protected function addPropBodyEvent(param1:PropMessage) : void
      {
         var _loc2_:PropBody = null;
         var _loc4_:int = 0;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            _loc2_.addEvent();
            _loc2_.newAddEventListener("click",onMousePropHandler);
            _loc2_.newAddEventListener("mouseOver",onMousePropHandler);
            if(!_loc2_.prop)
            {
               _loc2_.useHandCursor = false;
            }
            _loc4_++;
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc10_:Boolean = false;
         var _loc12_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:String = null;
         var _loc8_:Array = null;
         var _loc9_:Object = null;
         var _loc3_:int = 0;
         var _loc11_:String = null;
         var _loc2_:int = 0;
         var _loc7_:Object = null;
         var _loc5_:PropBody = param1.currentTarget as PropBody;
         if(_loc5_ != propEquip)
         {
            _loc10_ = _loc5_.icon.name == arrowName;
            _loc12_ = int(_loc5_.data);
            if(!_loc5_.prop && param1.type == "mouseOver")
            {
               _loc4_ = int(MovieClip(_loc5_.icon).currentFrame);
               if(_loc4_ != lockFrame)
               {
                  _loc6_ = ItemVoManager.getIns().getTipsContentById(226);
                  _loc8_ = _loc6_.split("N");
                  _loc6_ = _loc8_[0] + _loc4_ + _loc8_[1] + _loc4_ + _loc8_[2];
                  if(_loc10_)
                  {
                     _loc6_ += "\n" + ItemVoManager.getIns().getTipIdAndReplaces(297,"num",[_loc4_,_loc4_ + 1]);
                     _loc9_ = ItemVoManager.getIns().getConfigVoById(_loc4_,"GemPunch");
                     _loc3_ = int(_loc9_.consume_subType);
                     _loc11_ = ItemVoManager.getIns().getPropName(_loc3_);
                     _loc6_ = _loc6_.replace("name",_loc11_);
                     MovieClip(_loc5_.icon)["holeId"] = _loc3_;
                  }
               }
               else
               {
                  if(_loc12_ <= 3)
                  {
                     _loc2_ = 227;
                  }
                  else
                  {
                     _loc2_ = 224 + _loc12_;
                  }
                  _loc6_ = ItemVoManager.getIns().getTipsContentById(_loc2_);
               }
               TipsManager.getIns().showSimple(_loc6_,_loc5_);
               return;
            }
            if(!_loc5_.prop && _loc10_)
            {
               _loc4_ = int(MovieClip(_loc5_.icon).currentFrame);
               if(propEquip.prop.equipmentVo.holeLevMax == _loc4_)
               {
                  alert(587);
                  return;
               }
               _loc3_ = int(MovieClip(_loc5_.icon)["holeId"]);
               if(getBagItemNum(_loc3_) > 0)
               {
                  showAgainSure(_loc5_);
                  againView.param = {
                     "entityId":itemVo.entityId,
                     "i":int(_loc12_ - 1)
                  };
               }
               else
               {
                  alert(0,"道具不足");
               }
            }
         }
         if(_loc5_.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc5_.prop,_loc5_,tipType);
         }
         else if(_loc5_.prop)
         {
            TipsManager.getIns().removeTips();
            if(_loc5_ == propEquip)
            {
               this.newDispatchEvent("event-click",itemVo);
            }
            else
            {
               _loc7_ = {
                  "entityId":propEquip.prop.itemVo.entityId,
                  "i":_loc5_.prop.itemVo.pos
               };
               this.newDispatchEvent("change",_loc7_,0);
            }
         }
      }
      
      public function setStone(param1:Object) : void
      {
         if(propEquip.prop)
         {
            checkInlay(param1);
         }
         else
         {
            alert(0,"请先放上装备再镶嵌宝石");
         }
      }
      
      private function checkInlay(param1:Object) : void
      {
         var _loc8_:* = 0;
         var _loc7_:int = 0;
         var _loc2_:PropBody = null;
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:ItemVo = param1 as ItemVo;
         var _loc6_:PropVo = ItemVoManager.getIns().getConfigVoById(_loc4_.id) as PropVo;
         if(holes.length > 0 && holes[0] != "-1")
         {
            _loc8_ = -1;
            _loc7_ = 0;
            while(_loc7_ < holes.length)
            {
               _loc2_ = propMessage.propBodys[_loc7_ + 1];
               _loc5_ = int(holes[_loc7_]);
               if(!_loc2_.prop)
               {
                  if(_loc6_.quality <= _loc5_)
                  {
                     _loc8_ = _loc7_;
                     break;
                  }
               }
               _loc7_++;
            }
            if(_loc8_ >= 0)
            {
               _loc7_ = 0;
               while(_loc7_ < holes.length)
               {
                  _loc2_ = propMessage.propBodys[_loc7_ + 1];
                  if(_loc2_.prop && _loc2_.prop.propType == _loc6_.propType)
                  {
                     alert(0,"不可以镶嵌同类型的宝石");
                     return;
                  }
                  _loc7_++;
               }
               _loc3_ = {
                  "entityId":propEquip.prop.itemVo.entityId,
                  "i":_loc8_,
                  "itemId":_loc4_.id
               };
               this.newDispatchEvent("change",_loc3_,1);
            }
            else
            {
               alert(1252,"没有对应宝石品质的孔");
            }
         }
         else
         {
            alert(0,"该装备没有宝石孔不能镶嵌宝石");
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

