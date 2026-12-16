package modules.petEquip.view
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.EquInjectVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.ItemVo;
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
      
      private var txtZLName:TextField;
      
      private var txtZLCurr1:TextField;
      
      private var txtZLNext1:TextField;
      
      private var txtZLCurr2:TextField;
      
      private var txtZLNext2:TextField;
      
      private var btn_yjxx:SimpleButton;
      
      private var propEquip:PropBody;
      
      private var propZL:PropBody;
      
      private var lockFrame:int = 7;
      
      private var holes:Array = [];
      
      private var bagView:StoneBagView;
      
      private var arrowName:String = "arrow";
      
      private var againView:ItemAgainSure;
      
      private var injectMax:MovieClip;
      
      public function InlayView()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.x = 202;
         this.y = 110;
         mainPanel = addMovieClip("inlayPanel");
         super.render();
         onePageNum = 8;
         propMessage = createPropBodyMessage(0,0,onePageNum,onePageNum);
         setPosition();
         this.createText();
         createBag();
         againView = new ItemAgainSure();
         againView.newAddEventListener("event-click",onSure);
         createMax();
         btn_yjxx = this.getBtn("btn_yjxx");
         this.hides(["btn_yjxx"]);
         help = new BasicHelp(mainPanel);
         help.tip.addDisplayEvent("btn_yjxx",961);
      }
      
      private function createMax() : void
      {
         injectMax = this.mainPanel["injectMax"];
         var _loc1_:TextField = this.createTitleText(4,56,304,"",511);
         injectMax.addChild(_loc1_);
         this.addChild(injectMax);
      }
      
      private function createText() : void
      {
         createTextField(41,407,454,23).text = ItemVoManager.getIns().getTipsContentById(267);
         createTextField(237,300,76,28,"left",20,0).text = "下一级";
         txtZLName = this.createTextField(85,300,76,28,"left",20,0);
         txtZLCurr1 = this.createTextField(80,333,136,23,"left",16);
         txtZLCurr2 = this.createTextField(80,357,136,23,"left",16);
         txtZLNext1 = this.createTextField(235,333,78,23,"center",16,16737792);
         txtZLNext2 = this.createTextField(235,357,78,23,"center",16,16737792);
      }
      
      private function createBag() : void
      {
         bagView = new StoneBagView();
         bagView.newAddEventListener("event-click",onInlay);
         this.addChild(bagView);
      }
      
      private function onInlay(param1:MoonEvent) : void
      {
         setStone(param1.data);
      }
      
      private function showAgainSure(param1:PropBody) : void
      {
         this.parent.addChild(againView);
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
         var _loc1_:int = onePageNum - 2;
         var _loc5_:int = 130;
         var _loc3_:int = 117;
         var _loc12_:int = 110;
         _loc9_.setPosition(_loc5_,_loc3_);
         _loc9_.addEquipName("装备");
         propEquip = _loc9_;
         var _loc11_:Number = 6.283185307179586;
         var _loc6_:Number = 3.141592653589793;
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
         _loc9_ = propMessage.propBodys[onePageNum - 1];
         _loc9_.setPosition(11,302);
         propZL = _loc9_;
      }
      
      override protected function showProp() : void
      {
         var _loc3_:PropBody = null;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:MovieClip = null;
         var _loc5_:MovieClip = null;
         var _loc6_:ItemVo = null;
         var _loc7_:int = 0;
         removePropBodyAll(propMessage);
         if(itemVo == null)
         {
            return;
         }
         propEquip.addPropByItemVo(itemVo);
         propEquip.icon.visible = false;
         if(propEquip.prop.equipmentVo.hole != "-1")
         {
            holes = propEquip.prop.equipmentVo.hole.split(";");
            _loc8_ = 0;
            while(_loc8_ < holes.length)
            {
               _loc3_ = propMessage.propBodys[_loc8_ + 1];
               _loc2_ = int(holes[_loc8_]);
               _loc4_ = int(propEquip.prop.itemVo.gemHole[_loc8_]);
               _loc2_ = _loc4_ > _loc2_ ? _loc4_ : _loc2_;
               holes.splice(_loc8_,1,_loc2_);
               _loc1_ = MovieClip(_loc3_.icon);
               _loc1_.name = "";
               _loc1_.gotoAndStop(_loc2_);
               if(_loc1_.getChildByName(arrowName))
               {
                  _loc1_.removeChild(_loc1_.getChildByName(arrowName));
               }
               if(ItemVoManager.getIns().hasConfigVoById(_loc2_,"GemPunch"))
               {
                  _loc5_ = getMovieClip("upgradeGemArrow");
                  _loc5_.x = 13;
                  _loc5_.y = 11;
                  _loc5_.stop();
                  _loc5_.name = arrowName;
                  _loc1_.addChild(_loc5_);
                  _loc1_.name = _loc5_.name;
               }
               _loc8_++;
            }
         }
         Unify.hideShowNum([btn_yjxx],itemVo.inlayInfo.length);
         _loc8_ = 0;
         while(_loc8_ < itemVo.inlayInfo.length)
         {
            _loc6_ = itemVo.inlayInfo[_loc8_];
            _loc7_ = _loc6_.pos + 1;
            _loc3_ = propMessage.propBodys[_loc7_];
            _loc3_.addPropByItemVo(_loc6_);
            _loc3_.icon.visible = false;
            _loc8_++;
         }
         addPropBodyEvent(propMessage);
         if(bagView)
         {
            bagView.update();
         }
         showInject();
      }
      
      private function showInject() : void
      {
         var _loc3_:ConsumeVo = null;
         var _loc2_:int = itemVo.injectLevel;
         var _loc1_:EquInjectVo = Unify.vo(itemVo.id + "_" + (int(_loc2_ + 1)),"EquInject") as EquInjectVo;
         if(_loc1_)
         {
            propZL.addPropByItemVo(new ItemVo(int(_loc1_.consume_subType),0));
            _loc3_ = ConsumeManager.getIns().getShowValues(_loc1_)[0];
            propZL.addFenShu(_loc3_.numFormat,_loc3_.colorItem);
            _loc1_ = Unify.vo(itemVo.id + "_" + _loc2_,"EquInject") as EquInjectVo;
            txtZLCurr1.text = _loc1_.curr1;
            txtZLCurr2.text = _loc1_.curr2;
            txtZLNext1.text = _loc1_.next1;
            txtZLNext2.text = _loc1_.next2;
         }
         txtZLName.text = "淬灵" + _loc2_;
         _loc2_++;
         injectMax.visible = Unify.vo(itemVo.id + "_" + _loc2_,"EquInject") == null;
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
            if(_loc2_.icon)
            {
               _loc2_.icon.visible = true;
               if(_loc4_ != 0)
               {
                  MovieClip(_loc2_.icon).gotoAndStop(lockFrame);
               }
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
         if(_loc5_ != propEquip && _loc5_ != propZL)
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
            else if(_loc5_ != propZL)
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

import com.ywxgame.models.manager.BagModelManager;
import models.vo.players.ItemVo;
import modules.basic.BasicViewNumPage;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class StoneBagView extends BasicViewNumPage
{
   
   private var datas:Array;
   
   private var bm:BagModelManager = BagModelManager.getIns();
   
   public function StoneBagView()
   {
      super();
      createBag();
   }
   
   private function createBag() : void
   {
      onePageNum = 15;
      propMessage = createPropBodyMessage(333,35,onePageNum,3,5,5);
      createNumPageBar(45,420,362);
   }
   
   public function update() : void
   {
      updateViewer(recordPage);
   }
   
   override protected function updateViewer(param1:int) : void
   {
      var _loc4_:ItemVo = null;
      var _loc6_:int = 0;
      var _loc2_:PropBody = null;
      bm.type = "item common";
      removePropBodyAll(propMessage);
      var _loc5_:int = 0;
      var _loc3_:Array = [];
      bm.iterator.reset();
      while(bm.iterator.hasNext())
      {
         bm.iterator.next();
         _loc4_ = bm.getItemVoByIndexPropSubType(_loc5_++,1);
         if(_loc4_)
         {
            _loc3_.push(_loc4_);
         }
      }
      _loc5_ = 0;
      _loc6_ = 0;
      while(_loc6_ < onePageNum)
      {
         _loc4_ = _loc3_[_loc6_ + onePageNum * param1];
         if(_loc4_)
         {
            _loc2_ = propMessage.propBodys[_loc5_++];
            _loc2_.addPropByItemVo(_loc4_);
         }
         _loc6_++;
      }
      addPropBodyEvent(propMessage);
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc3_:ItemVo = null;
      super.onMousePropHandler(param1);
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop && param1.type == "click")
      {
         TipsManager.getIns().removeTips();
         _loc3_ = _loc2_.prop.itemVo;
         if(_loc2_.prop.propType == 1202 || _loc2_.prop.propType == 1206)
         {
            alert(267);
            return;
         }
         this.newDispatchEvent("event-click",_loc3_);
      }
   }
}
