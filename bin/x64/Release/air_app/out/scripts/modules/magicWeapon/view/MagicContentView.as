package modules.magicWeapon.view
{
   import com.ywxgame.face.IUpdateByObject;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MagicweaponAdvanceVo;
   import models.vo.module.MagicweaponLevVo;
   import models.vo.module.MagicweaponVo;
   import models.vo.players.ItemVo;
   import modules.utils.DisplayObjectTips;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class MagicContentView extends BasicMagicView implements IUpdateByObject
   {
      
      private var icon:MovieClip;
      
      private var mwVo:MagicweaponVo;
      
      private var mwlVo:MagicweaponLevVo;
      
      private var mwAVo:MagicweaponAdvanceVo;
      
      private var btnEquip:McMoreButton;
      
      private var btnCompose:McMoreButton;
      
      private var txtSpirit:TextField;
      
      private var txtName:TextField;
      
      private var positions:Array = [120,78,42,6];
      
      private var item:Item;
      
      private var hasCan:Boolean;
      
      private var doTips:DisplayObjectTips;
      
      private var btns:Array = [];
      
      private var targetIdNums:Array;
      
      public function MagicContentView()
      {
         super();
         doTips = new DisplayObjectTips();
         setPosition(214,82);
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SimpleButton = null;
         mainPanel = addMovieClip("contentPanel");
         super.render();
         icon = mainPanel["icon"];
         icon.stop();
         btnEquip = createMcMoreButton("btnEquip");
         btnCompose = createMcMoreButton("btnCompose");
         txtSpirit = createTextField(24,375,275,23,"center",16,6233605);
         txtName = createTextField(66,41,169,26,"center",18,6233605);
         propMessage = createPropBodyMessage(6,308,4,4,17,0);
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = this.getSimpleButton("btnGoGet");
            _loc1_.name = String(_loc2_);
            _loc1_.addEventListener("click",onClick);
            propMessage.addChild(_loc1_);
            btns.push(_loc1_);
            _loc2_++;
         }
         item = new Item();
         mainPanel["container"].addChild(item);
         checkVip();
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc3_:int = Number(param1.target.name);
         var _loc2_:Object = targetIdNums[_loc3_];
         this.newDispatchEvent("change",_loc2_);
      }
      
      private function checkVip() : void
      {
         var _loc3_:Boolean = VipModelManager.getIns().vipVo.isMagicweaponLev == 1;
         var _loc2_:MovieClip = mainPanel["btnCompose"];
         var _loc1_:SimpleButton = getBtn("btnMoneyUp");
         Unify.show(_loc2_,_loc1_);
         if(_loc3_)
         {
            _loc1_.visible = true;
            Unify.displayRank([_loc2_,_loc1_],2,50,0,20,410);
         }
         else
         {
            _loc1_.visible = false;
            _loc2_.x = 98;
            _loc2_.y = 410;
         }
         if(mwlVo == null)
         {
            _loc1_.visible = false;
            _loc2_.visible = false;
         }
         if(currentItemVo == null)
         {
            _loc1_.visible = false;
            _loc2_.x = 98;
            _loc2_.y = 410;
         }
      }
      
      public function updateByObject(param1:Object) : void
      {
      }
      
      public function putOnDown() : void
      {
         if(userVo.equipments.amulet)
         {
            btnEquip.currentPage = 1;
            Unify.show(icon);
         }
         else
         {
            btnEquip.currentPage = 0;
            Unify.hide(icon);
         }
         checkIcon(userVo);
      }
      
      override public function updateItemVo(param1:Object) : void
      {
         if(currentItemVo)
         {
            currentItemVo.inBody = false;
            currentItemVo.buildFromObject(param1);
            if(userVo.equipments.amulet)
            {
               if(userVo.equipments.amulet.id == currentItemVo.id)
               {
                  currentItemVo.inBody = true;
               }
            }
         }
         else
         {
            currentItemVo = new ItemVo();
            currentItemVo.buildFromObject(param1);
         }
         moVo.id = currentItemVo.id;
         updateView();
      }
      
      public function updateProp() : void
      {
         updateView();
      }
      
      override protected function updateView() : void
      {
         var _loc1_:String = null;
         var _loc2_:Vector.<ConsumeVo> = undefined;
         Unify.hide(icon,btnEquip.buttonmc,txtSpirit);
         Unify.hide(propMessage.array);
         btnEquip.currentPage = 0;
         if(currentItemVo && currentItemVo.inBody == true)
         {
            Unify.show(icon);
            btnEquip.currentPage = 1;
            checkIcon(userVo);
         }
         mwlVo = null;
         if(currentItemVo)
         {
            Unify.show(btnEquip.buttonmc);
            btnCompose.currentPage = 1;
            _loc1_ = moVo.id + "_" + currentItemVo.level;
            if(ItemVoManager.getIns().hasConfigVoById(_loc1_,"MagicweaponLev"))
            {
               mwlVo = ItemVoManager.getIns().getConfigVoById(_loc1_,"MagicweaponLev") as MagicweaponLevVo;
            }
         }
         else
         {
            btnCompose.currentPage = 0;
            mwlVo = ItemVoManager.getIns().getConfigVoById(moVo.id + "_0","MagicweaponLev") as MagicweaponLevVo;
         }
         mwVo = ItemVoManager.getIns().getConfigVoById(moVo.id,"Magicweapon") as MagicweaponVo;
         txtName.text = mwVo.name;
         if(mwlVo)
         {
            if(btnCompose.currentPage == 0)
            {
               _loc2_ = ConsumeManager.getIns().getShowValues(mwlVo);
            }
            else
            {
               _loc2_ = ConsumeManager.getIns().getShowValues(mwlVo);
            }
            Unify.show(btnCompose.buttonmc);
            setProp(_loc2_);
            if(btnCompose.currentPage == 0)
            {
               hasCan = ConsumeManager.getIns().checkNodeEnough(mwlVo);
            }
            else if(btnCompose.currentPage == 1)
            {
               hasCan = ConsumeManager.getIns().checkNodeEnough(mwlVo);
            }
            doTips.updateTips(getBtn("btnMoneyUp"),0,ItemVoManager.getIns().getTipIdAndReplace(244,"num",mwlVo.vipMagicweaponLevTicket));
         }
         else
         {
            Unify.hide(propMessage.array);
            Unify.hide(btnCompose.buttonmc);
         }
         item.setData(mwVo.resourceId);
         checkVip();
         checkIsAdvance();
         checkBtnGets();
      }
      
      private function checkBtnGets() : void
      {
         var _loc6_:int = 0;
         var _loc4_:PropBody = null;
         var _loc1_:int = 0;
         var _loc3_:SimpleButton = null;
         var _loc5_:Array = null;
         var _loc2_:int = 0;
         Unify.hide(btns);
         targetIdNums = [];
         _loc6_ = 0;
         while(_loc6_ < 4)
         {
            _loc4_ = propMessage.propBodys[_loc6_];
            if(_loc4_.visible)
            {
               _loc1_ = _loc4_.prop.ID;
               if(Unify.vo(_loc1_,"PropExchange"))
               {
                  _loc3_ = btns[_loc6_];
                  _loc3_.x = _loc4_.x + 1;
                  _loc3_.y = _loc4_.height + 5;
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
      
      private function setProp(param1:Vector.<ConsumeVo>) : void
      {
         var _loc6_:int = 0;
         var _loc5_:ConsumeVo = null;
         var _loc2_:PropBody = null;
         var _loc3_:ItemVo = null;
         var _loc4_:int = 0;
         removePropBodyAll(propMessage);
         Unify.hide(propMessage.array);
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc5_ = param1[_loc6_];
            if(_loc5_.type == "spirit")
            {
               Unify.show(txtSpirit);
               txtSpirit.text = "灵魂：" + UserModelManager.getIns().getCurretPlayerInfo().spirit + "/" + _loc5_.numFormat;
            }
            else if(_loc5_.type == "item")
            {
               _loc2_ = propMessage.propBodys[_loc4_++];
               _loc2_.visible = true;
               _loc3_ = new ItemVo();
               _loc3_.id = _loc5_.id;
               _loc2_.addPropByItemVo(_loc3_);
               _loc2_.addFenShu(_loc5_.numFormat,_loc5_.colorItem);
            }
            _loc6_++;
         }
         if(_loc4_ > 0)
         {
            addPropBodyEvent(propMessage);
            propMessage.x = positions[_loc4_ - 1];
         }
         else
         {
            Unify.hide(propMessage.array);
         }
      }
      
      private function checkIsAdvance() : void
      {
         var _loc1_:Vector.<ConsumeVo> = undefined;
         if(currentItemVo && mwVo.isAdvance == 1)
         {
            mwAVo = ItemVoManager.getIns().getConfigVoById(mwVo.id,"MagicweaponAdvance") as MagicweaponAdvanceVo;
            if(currentItemVo.level == mwAVo.levelMax)
            {
               hasCan = ConsumeManager.getIns().checkNodeEnough(mwAVo);
               Unify.show(propMessage.array);
               Unify.show(btnCompose.buttonmc);
               btnCompose.currentPage = 2;
               btnCompose.buttonmc.x = 98;
               _loc1_ = ConsumeManager.getIns().getShowValues(mwAVo);
               setProp(_loc1_);
            }
         }
      }
      
      private function checkIcon(param1:UserVO) : void
      {
         if(param1 == UserModelManager.getIns().playerUserVo1)
         {
            icon.gotoAndStop(2);
         }
         else if(param1 == UserModelManager.getIns().playerUserVo2)
         {
            icon.gotoAndStop(3);
         }
         else
         {
            icon.gotoAndStop(1);
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:McMoreButton = param1.currentTarget as McMoreButton;
         if(_loc3_ == btnEquip)
         {
            if(btnEquip.currentPage == 0)
            {
               this.newDispatchEvent("event-click",{
                  "type":"CMD_PUT_ON_ITEM",
                  "itemVo":currentItemVo
               });
            }
            else
            {
               this.newDispatchEvent("event-click",{
                  "type":"CMD_PUT_DOWN_ITEM",
                  "itemVo":currentItemVo
               });
            }
         }
         else if(hasCan)
         {
            if(btnCompose.currentPage == 0)
            {
               _loc2_ = {
                  "type":"COMPOSE",
                  "id":mwVo.id
               };
            }
            else if(btnCompose.currentPage == 1)
            {
               _loc2_ = {
                  "type":"UPGRADE",
                  "id":currentItemVo.entityId
               };
            }
            else if(btnCompose.currentPage == 2)
            {
               _loc2_ = {
                  "type":"ADVANCE",
                  "id":currentItemVo.entityId
               };
            }
            this.newDispatchEvent("event-click",_loc2_);
         }
         else if(mwlVo)
         {
            if(mwlVo.consume_subType == "spirit")
            {
               alert(0,"灵魂不足");
            }
            else
            {
               alert(0,"道具不足");
            }
         }
         else
         {
            alert(0,"道具不足");
         }
      }
      
      public function get moneyUpgradeData() : Object
      {
         var _loc1_:Object = {"id":currentItemVo.entityId};
         var _loc2_:String = ItemVoManager.getIns().getTipIdAndReplace(246,"num",mwlVo.vipMagicweaponLevTicket);
         _loc1_["tip"] = _loc2_;
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         if(item)
         {
            item.removeFromParent(true);
            item = null;
            icon = null;
            currentItemVo = null;
            mwVo = null;
            btnEquip = null;
            btnCompose = null;
            txtSpirit = null;
            txtName = null;
            positions = null;
            doTips.dispose();
            doTips = null;
         }
         super.dispose();
      }
   }
}

import com.greensock.TweenLite;
import com.wdcgame.engine.managers.ResourceManager;
import com.wdcgame.engine.model.ResourceVO;
import com.ywxgame.face.IData;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import org.moon.event.MoonEvent;

class Item extends BasicView implements IData
{
   
   private var icon:IconLoad;
   
   public function Item()
   {
      super();
      icon = new IconLoad();
      icon.newAddEventListener("complete",onComplete);
      this.addChild(icon);
      onTweenStart();
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:ResourceVO = ResourceManager.getIns().getResourceByID(int(param1));
      icon.load(icon.getIconUrl(_loc2_.icon1),-25,-25);
   }
   
   private function onTweenStart() : void
   {
      if(icon)
      {
         TweenLite.to(icon,1,{
            "y":-10,
            "onComplete":onTweenOver
         });
      }
   }
   
   private function onTweenOver() : void
   {
      if(icon)
      {
         TweenLite.to(icon,1,{
            "y":10,
            "onComplete":onTweenStart
         });
      }
   }
   
   private function onComplete(param1:MoonEvent) : void
   {
      icon.setIconPos(-(icon.width >> 1),-(icon.height >> 1));
   }
   
   override public function dispose() : void
   {
      if(icon)
      {
         icon.removeFromParent(true);
         icon = null;
      }
      super.dispose();
   }
}
