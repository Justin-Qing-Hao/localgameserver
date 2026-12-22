package modules.refineEquip.view
{
   import com.ywxgame.models.manager.RefineEquipManager;
   import controllers.ClickRoleHead;
   import flash.display.MovieClip;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import modules.utils.CreateComponent;
   import modules.utils.MathUtils;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;

   public class REInlayView extends REAbcView
   {

      protected var beadMessage:PropMessage;

      protected var tabbar:McTabBar;

      protected var attrBag:REAttrBagView;

      protected var uvo:UserVO;

      protected var symbol:String = "_0_";

      protected var arrTxts:Object = {};

      public function REInlayView()
      {
         super();
      }

      override protected function render() : void
      {
         mainPanel = addMovieClip("inlayPanel");
         super.render();
         this.createAttrBag();
         this.createPropMessage();
         this.createTabbar();
      }

      protected function createAttrBag() : void
      {
         attrBag = new REAttrBagView(this.moduleName);
         attrBag.setType("REInlayView");
         this.addChild(attrBag);
         attrBag.setCanDrag();
         attrBag.newAddEventListener("event-click",onAttrBag);
         attrBag.setDragText();
      }

      protected function createPropMessage() : void
      {
         var _loc11_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:MovieClip = null;
         var _loc7_:ArrowAndText = null;
         var _loc1_:String = null;
         var _loc6_:MovieClip = null;
         var _loc5_:Array = ["防具","头盔","武器"];
         var _loc9_:Object = {
            "orvRed":"1",
            "orvYellow":"2",
            "orvBlue":"3",
            "core":"灵核",
            "beidon":"灵枢"
         };
         var _loc8_:Array = ["armor_1","helmet_1","weapon_1"];
         var _loc4_:Array = ["armor_1_0_orvRed","armor_1_0_orvYellow","armor_1_0_orvBlue","helmet_1_0_orvRed","helmet_1_0_orvBlue","beidon","core","weapon_1_0_orvBlue","weapon_1_0_orvYellow","weapon_1_0_orvRed","helmet_1_0_orvYellow"];
         propMessage = this.createPropBodyMessage(0,0,_loc8_.length);
         beadMessage = this.createPropBodyMessage(0,0,_loc4_.length);
         _loc11_ = 0;
         while(_loc11_ < _loc8_.length)
         {
            _loc2_ = propMessage.propBodys[_loc11_];
            _loc3_ = this.getMc(_loc8_[_loc11_]);
            _loc2_.setXY(_loc3_.x,_loc3_.y);
            _loc2_.name = _loc3_.name;
            _loc2_.addEquipName(_loc5_[_loc11_]);
            _loc11_++;
         }
         _loc11_ = 0;
         while(_loc11_ < _loc4_.length)
         {
            _loc2_ = beadMessage.propBodys[_loc11_];
            _loc3_ = this.getMc(_loc4_[_loc11_]);
            _loc2_.setXY(_loc3_.x,_loc3_.y);
            _loc2_.name = _loc3_.name;
            _loc7_ = new ArrowAndText(this.moduleName);
            _loc7_.name = _loc3_.name;
            _loc7_.setParent(this,_loc3_.x,_loc3_.y);
            arrTxts[_loc3_.name] = _loc7_;
            for(var _loc10_:String in _loc9_)
            {
               if(_loc3_.name.indexOf(_loc10_) >= 0)
               {
                  _loc1_ = _loc9_[_loc10_];
                  if(Number(_loc1_) >= 1)
                  {
                     _loc6_ = getMovieClip("gemStone");
                     _loc6_.gotoAndStop(Number(_loc1_));
                     _loc2_.addIcon(_loc6_,5,5);
                  }
                  else
                  {
                     _loc2_.addEquipName(_loc1_);
                  }
                  if(_loc10_ == "core")
                  {
                     _loc2_.getPropBg().visible = false;
                  }
                  break;
               }
            }
            _loc11_++;
         }
      }

      override public function updateView() : void
      {
         var _loc12_:int = 0;
         var _loc3_:PropBody = null;
         var _loc7_:ArrowAndText = null;
         var _loc4_:Array = null;
         var _loc11_:String = null;
         var _loc10_:String = null;
         var _loc5_:Object = null;
         var _loc1_:Object = null;
         var _loc2_:int = 0;
         var _loc9_:Object = null;
         var _loc6_:ItemVo = null;
         attrBag.updateItem();
         this.removePropBodyAll(beadMessage);
         if(tabbar.tabbarIndex == 0)
         {
            uvo = Unify.player.p1;
         }
         else
         {
            uvo = Unify.player.p2;
         }
         var _loc8_:Object = null;
         if(uvo)
         {
            _loc8_ = RefineEquipManager.getIns().getStengthPart(tabbar.tabbarIndex);
         }
         if(!_loc8_)
         {
            _loc8_ = {};
         }
         _loc12_ = 0;
         while(_loc12_ < beadMessage.propBodys.length)
         {
            _loc3_ = beadMessage.propBodys[_loc12_];
            Unify.imageIsGray(_loc3_,false);
            _loc7_ = arrTxts[_loc3_.name] as ArrowAndText;
            if(_loc7_)
            {
               _loc7_.setData(null);
            }
            _loc4_ = _loc3_.name.split(symbol);
            _loc11_ = String(_loc4_[0]);
            _loc10_ = _loc4_.length > 1 ? String(_loc4_[1]) : null;
            if(_loc10_)
            {
               _loc5_ = _loc8_[_loc11_];
               if(_loc5_)
               {
                  _loc1_ = _loc5_[_loc10_];
                  _loc2_ = 0;
                  if(_loc1_)
                  {
                     _loc2_ = int(Number(_loc1_.lv) || 0);
                  }
                  _loc9_ = {
                     "part":_loc11_,
                     "orvPart":_loc10_,
                     "id":0,
                     "level":_loc2_
                  };
                  if(_loc1_ && int(_loc1_.orvId) > 0)
                  {
                     _loc6_ = new ItemVo(int(_loc1_.orvId),1);
                     _loc3_.addPropByItemVo(_loc6_);
                     _loc3_.icon.visible = false;
                     _loc3_.prop.data = {"level":_loc1_.lv || 0};
                     _loc9_.id = _loc6_.id;
                     if(!uvo.equipments[_loc11_])
                     {
                        Unify.imageIsGray(_loc3_,true);
                     }
                  }
                  if(_loc7_)
                  {
                     _loc7_.setData(_loc9_);
                  }
               }
            }
            else if(_loc11_ == "core" && uvo && uvo.equipments.core)
            {
               _loc6_ = uvo.equipments.core.clone;
               _loc3_.addPropByItemVo(_loc6_);
               _loc3_.icon.visible = false;
               if(_loc7_)
               {
                  _loc7_.setData({
                     "itemVo":_loc6_,
                     "part":_loc11_,
                     "id":_loc6_.id,
                     "level":Number(_loc1_.lv) || 0
                  });
               }
            }
            _loc12_++;
         }
         this.addPropBodyEvent(beadMessage);
         this.updateProp();
      }

      protected function createTabbar() : void
      {
         tabbar = this.getMcTabBar(["p1","p2"]);
         tabbar.tabbarIndex = 0;
         tabbar.visible = false;
         if(Unify.hasP2)
         {
            createTwoHead();
         }
      }

      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar.tabbarIndex == 0)
         {
            uvo = Unify.player.p1;
         }
         else
         {
            uvo = Unify.player.p2;
         }
         RefineEquipManager.getIns().index = tabbar.tabbarIndex;
         attrBag.pNum = tabbar.tabbarIndex;
         this.updateProp();
         this.updateView();
      }

      protected function onAttrBag(param1:MoonEvent) : void
      {
         var _loc11_:int = 0;
         var _loc4_:PropBody = null;
         var _loc10_:int = 0;
         var _loc12_:* = undefined;
         var _loc3_:int = 0;
         var _loc9_:String = null;
         var _loc7_:ItemVo = null;
         var _loc6_:String = null;
         var _loc8_:PropBody = param1.data as PropBody;
         var _loc2_:Prop = _loc8_ ? _loc8_.prop : param1.data as Prop;
         if(!_loc2_ || !_loc2_.itemVo)
         {
            return;
         }
         var _loc5_:Object = _loc8_ ? _loc8_ : _loc2_;
         _loc11_ = 0;
         while(_loc11_ < beadMessage.propBodys.length)
         {
            _loc4_ = beadMessage.propBodys[_loc11_];
            if(MathUtils.twoDistance(_loc5_,_loc4_) < 30)
            {
               _loc10_ = _loc2_.ID;
               if(_loc4_.hasProp && _loc4_.prop.ID == _loc10_)
               {
                  return;
               }
               _loc12_ = Unify.vo(_loc10_,"SpiritOrbAtt");
               if(!_loc12_)
               {
                  _loc12_ = _loc2_.equipmentVo;
               }
               if(_loc4_.name.indexOf(_loc12_.part) >= 0)
               {
                  _loc3_ = tabbar.tabbarIndex;
                  _loc9_ = _loc4_.name.split(symbol)[0];
                  _loc7_ = _loc2_.itemVo;
                  _loc6_ = _loc7_.entityId;
                  this.newDispatchEvent("change",{
                     "entityId":_loc6_,
                     "itemVo":_loc7_,
                     "itemId":_loc10_,
                     "part":_loc9_,
                     "index":_loc3_
                  });
               }
               else
               {
                  this.alert(0,"请使用相同的部位");
               }
               return;
            }
            _loc11_++;
         }
         _loc11_ = 0;
         while(_loc11_ < propMessage.propBodys.length)
         {
            _loc4_ = propMessage.propBodys[_loc11_];
            if(MathUtils.twoDistance(_loc5_,_loc4_) < 30)
            {
               this.alert(0,"不可镶嵌到装备栏上");
               return;
            }
            _loc11_++;
         }
      }

      protected function updateProp() : void
      {
         var _loc5_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc4_:int = 0;
         var _loc1_:PropBody = null;
         this.removePropBodyAll(propMessage);
         var _loc3_:Vector.<ItemVo> = uvo.equipments.realEquip_1;
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc5_];
            if(_loc2_)
            {
               _loc4_ = 0;
               while(_loc4_ < propMessage.propBodys.length)
               {
                  _loc1_ = propMessage.propBodys[_loc4_];
                  if(_loc1_.name.indexOf(_loc2_.part) >= 0)
                  {
                     _loc1_.addPropByItemVo(_loc2_);
                     _loc1_.icon.visible = false;
                  }
                  _loc4_++;
               }
            }
            _loc5_++;
         }
         this.addPropBodyEvent(propMessage);
      }

      override protected function onClickPropHandler(param1:PropBody) : void
      {
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc5_:ItemVo = null;
         var _loc4_:String = null;
         var _loc2_:Boolean = false;
         if(param1.parent == beadMessage)
         {
            _loc3_ = tabbar.tabbarIndex;
            _loc6_ = param1.name.split(symbol)[0];
            _loc5_ = param1.prop.itemVo;
            _loc4_ = _loc5_.entityId;
            _loc2_ = true;
            this.newDispatchEvent("change",{
               "entityId":_loc4_,
               "itemVo":_loc5_,
               "isDown":_loc2_,
               "itemId":param1.prop.ID,
               "part":_loc6_,
               "index":_loc3_
            });
         }
      }

      private function createTwoHead() : void
      {
         CreateComponent.createTwoHead(this,(function():*
         {
            var onChange:Function;
            return onChange = function(param1:*):void
            {
               tabbar.tabbarIndex = param1.data;
               ClickRoleHead.index = param1.data;
            };
         })());
      }

      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.display.DisplayObjectContainer;
import flash.text.TextField;
import modules.basic.BasicView;
import modules.refineEquip.view.REAStart;
import modules.utils.Unify;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class ArrowAndText extends BasicView
{

   protected var arrow:McButton;

   protected var text:TextField;

   protected var star:REAStart;

   public var data:Object;

   public function ArrowAndText(param1:String)
   {
      super();
      this.moduleName = param1;
   }

   override protected function render() : void
   {
      arrow = this.createMcButton(null,null,"upgradeGemArrow");
      arrow.setButtonMcXY(1,31);
      arrow.newAddEventListener("event-over",onMoonHandler);
      text = this.createTextField(33,4,23,22,"right",15,16777215,true,5905925);
      text.text = "+0";
      star = new REAStart(this.moduleName);
      this.addChild(star);
      star.setXY(27,4);
      star.visible = false;
   }

   public function setData(param1:Object) : void
   {
      this.visible = !!param1;
      this.data = param1;
      var _loc2_:int = 0;
      if(param1 && param1.level)
      {
         _loc2_ = int(param1.level);
      }
      text.text = "+" + _loc2_;
      star.visible = false;
      if(param1 && param1.itemVo)
      {
         if(param1.itemVo.part == "core")
         {
            text.text = "";
            star.visible = true;
            star.value = param1.itemVo.injectLevel;
         }
      }
      if(param1 && param1.part != "core")
      {
         arrow.visible = param1.id > 0;
         text.visible = param1.level > 0;
         if(arrow.visible)
         {
            text.visible = true;
         }
      }
   }

   public function setParent(param1:DisplayObjectContainer, param2:Number, param3:Number) : void
   {
      param1.addChild(this);
      this.x = param2;
      this.y = param3;
   }

   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:String = null;
      if(param1.type == "event-over")
      {
         _loc2_ = "点击可开启强化功能";
         if(data.part == "core")
         {
            _loc2_ = "点击可开启升星进阶功能";
         }
         TipsManager.getIns().showSimple(_loc2_,arrow.buttonmc);
         return;
      }
      TipsManager.getIns().removeTips();
      if(!data)
      {
         this.alert(0,"未镶嵌时不可开启");
         return;
      }
      if(data.part == "core")
      {
         Unify.sendNotification("OPEN_CORE_STAR_MEDIATOR",data);
      }
      else
      {
         Unify.sendNotification("OPEN_GEM_STRONG_MEDIATOR",data);
      }
   }
}
