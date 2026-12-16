package modules.secretSkill
{
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.ywxgame.models.manager.FunctionOpenManager;
   import models.vo.module.SecretSkillVo;
   import models.vo.module.SkillInitVo;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class SecretSkillModule extends BasicModule
   {
      
      private var lists:Array;
      
      private var items:Array;
      
      private var skillId:int;
      
      public function SecretSkillModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.createItem();
         this.createTitleText(99,530,100,"",958,"left");
         this.getBtn("btnGo").visible = FunctionOpenManager.getIns().isOpenById(78);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.newAddEventListener("change",onClick);
            this.addChild(_loc1_);
            this.items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,15,0,93,69);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc8_:int = 0;
         var _loc3_:Item = null;
         var _loc5_:SecretSkillVo = null;
         var _loc7_:Object = null;
         super.setInitData(param1);
         skillId = param1.localData;
         _loc8_ = 0;
         while(_loc8_ < this.items.length)
         {
            _loc3_ = this.items[_loc8_];
            _loc3_.setMainSkillId(skillId);
            _loc8_++;
         }
         var _loc6_:SkillInitVo = Unify.vo(skillId,"SkillInit");
         var _loc2_:Array = _loc6_.secretSkillIds;
         var _loc4_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc5_ = Unify.vo(_loc2_[_loc8_],"SecretSkill");
            _loc7_ = SkillModelManager.getIns().getSecretSkillChild(_loc5_.id);
            if(_loc7_ && _loc7_.equip == 1)
            {
               _loc4_.unshift(_loc5_);
            }
            else
            {
               _loc4_.push(_loc5_);
            }
            _loc8_++;
         }
         setData(_loc4_);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < this.items.length)
         {
            _loc1_ = this.items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         onePageNum = 3;
         lists = param1 as Array;
         createNumPageBar(lists.length,475,525);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         if(lists)
         {
            Unify.hide(items);
            _loc4_ = 0;
            while(_loc4_ < items.length)
            {
               _loc3_ = _loc4_ + param1 * onePageNum;
               _loc2_ = items[_loc4_];
               if(_loc3_ < lists.length)
               {
                  _loc2_.visible = true;
                  _loc2_.setData(lists[_loc3_]);
               }
               _loc4_++;
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.wdcgame.engine.managers.SkillModelManager;
import com.ywxgame.models.manager.ConsumeManager;
import com.ywxgame.models.vo.ConsumeVo;
import controllers.ClickRoleHead;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.SecretSkillVo;
import models.vo.players.ItemVo;
import modules.abc.AttrManager;
import modules.basic.BasicView;
import modules.utils.IconLoad;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropColor;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView
{
   
   private var btnActive:SimpleButton;
   
   private var btnUpgrade:SimpleButton;
   
   private var btnClear:SimpleButton;
   
   private var btnEquip:McMoreButton;
   
   private var iconMask:MovieClip;
   
   private var txtName:TextField;
   
   private var txtLevel:TextField;
   
   private var txtQuality:TextField;
   
   private var txtCurr:Array = [];
   
   private var txtNext:Array = [];
   
   private var txtAttr:TextField;
   
   private var vo:SecretSkillVo;
   
   private var propBody:PropBody;
   
   private var iconLoad:IconLoad;
   
   private var mainSkillId:int;
   
   private var so:Object;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc2_:int = 0;
      var _loc1_:int = 0;
      this.mainPanel = this.addMovieClip("item");
      btnActive = this.getBtn("btnActive");
      btnUpgrade = this.getBtn("btnUpgrade");
      btnClear = this.getBtn("btnClear");
      btnEquip = this.createMcMoreButton("btnEquip");
      btnActive.addEventListener("click",onClick);
      btnUpgrade.addEventListener("click",onClick);
      btnClear.addEventListener("click",onClick);
      iconMask = this.getMc("iconMask");
      txtName = this.createTextField(56,2,136,25,"center",18);
      txtLevel = this.createTextField(107,54,70,25,"left",18);
      txtQuality = this.createTextField(107,86,70,25,"left",18);
      txtAttr = this.createtTitleTextMultiline(16,257,212,60,"",0,16);
      _loc2_ = 0;
      while(_loc2_ < 3)
      {
         _loc1_ = 148 + _loc2_ * 38;
         txtCurr.push(this.createTextField(16,_loc1_,101,23,"left",16));
         txtNext.push(this.createTextField(142,_loc1_,101,23,"left",16));
         _loc2_++;
      }
      propBody = new PropBody(skin);
      propBody.x = 25;
      propBody.y = 45;
      this.addChild(propBody);
      iconLoad = new IconLoad();
      iconLoad.x = 12;
      iconLoad.y = 10;
      propBody.addChild(iconLoad);
      propMessage = this.createPropBodyMessage(120,336,3,3,5);
      propMessage.setCenterRank(3);
   }
   
   public function setMainSkillId(param1:int) : void
   {
      mainSkillId = param1;
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:int = 1 - btnEquip.currentPage;
      this.newDispatchEvent("change",{
         "secretId":vo.id,
         "index":ClickRoleHead.index,
         "type":_loc2_
      });
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:Boolean = Boolean(param1.target == btnClear ? 1 : 0);
      this.newDispatchEvent("event-click",{
         "secretId":vo.id,
         "index":ClickRoleHead.index,
         "isClear":_loc2_
      });
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as SecretSkillVo;
      iconLoad.loadByResource(vo.resourceId,"icon2");
      iconMask.gotoAndStop(vo.type);
      txtName.text = vo.name;
      this.update();
   }
   
   public function update() : void
   {
      var _loc2_:Boolean = false;
      var _loc8_:int = 0;
      var _loc13_:TextField = null;
      var _loc12_:TextField = null;
      var _loc4_:String = null;
      var _loc7_:Array = null;
      var _loc10_:int = 0;
      var _loc14_:Vector.<ConsumeVo> = undefined;
      var _loc3_:ConsumeVo = null;
      var _loc11_:PropBody = null;
      so = SkillModelManager.getIns().getSecretSkillChild(vo.id) || {};
      var _loc5_:int = int(so.level || 0);
      txtLevel.text = "等级：Lv" + _loc5_;
      txtQuality.text = "品质：" + PropColor.TYPES[vo.quality];
      var _loc6_:Array = [vo.attributeT,vo.attributeT2,vo.attributeT3];
      var _loc9_:Array = [vo.attributeV,vo.attributeV2,vo.attributeV3];
      _loc8_ = 0;
      while(_loc8_ < _loc6_.length)
      {
         _loc13_ = txtCurr[_loc8_];
         _loc12_ = txtNext[_loc8_];
         _loc4_ = _loc6_[_loc8_];
         _loc7_ = _loc9_[_loc8_];
         _loc13_.text = AttrManager.attributeToName(_loc4_) + " " + Unify.round(_loc7_[_loc5_]);
         if(_loc5_ < vo.levelMax)
         {
            _loc12_.text = AttrManager.attributeToName(_loc4_) + " " + Unify.round(_loc7_[_loc5_ + 1]);
         }
         else
         {
            _loc12_.text = "";
            _loc2_ = true;
         }
         _loc8_++;
      }
      txtAttr.text = vo.describe;
      var _loc1_:int = int(so.equip || 0);
      if(_loc1_ == 1)
      {
         iconMask.gotoAndStop(3);
      }
      else
      {
         iconMask.gotoAndStop(vo.type + 1);
      }
      this.updateBtn();
      this.hide("maxIcon");
      this.btnEquip.buttonmc.x = 4;
      this.show("arrow");
      if(_loc2_)
      {
         this.shows(["arrow","btnActive","btnUpgrade"]);
         this.propMessage.visible = !_loc2_;
         this.getMc("maxIcon").visible = _loc2_;
         this.hides(["arrow","btnActive","btnUpgrade"]);
         btnEquip.buttonmc.x = 70;
         return;
      }
      if(_loc5_ < vo.attributeV.length)
      {
         _loc10_ = int(vo.consumeId[_loc5_]);
         _loc14_ = ConsumeManager.getIns().getConsumeVosByConfigIds([_loc10_]);
         this.removePropBodyAll(propMessage);
         propMessage.setCenterRank(_loc14_.length);
         propMessage.visible = true;
         _loc8_ = 0;
         while(_loc8_ < _loc14_.length)
         {
            _loc3_ = _loc14_[_loc8_];
            _loc11_ = propMessage.propBodys[_loc8_];
            _loc11_.addPropByItemVo(new ItemVo(_loc3_.id,0));
            _loc11_.addFenShu(_loc3_.numFormat,_loc3_.colorItem);
            _loc8_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      else
      {
         propMessage.visible = false;
      }
   }
   
   public function updateBtn() : void
   {
      this.hides(["btnActive","btnUpgrade","btnClear"]);
      btnEquip.buttonmc.visible = false;
      if(so.hasOwnProperty("level"))
      {
         this.shows(["btnUpgrade","btnClear"]);
         btnEquip.buttonmc.visible = true;
      }
      else
      {
         this.show("btnActive");
      }
      var _loc1_:int = int(so.equip || 0);
      btnEquip.currentPage = _loc1_;
   }
   
   private function get skin() : MovieClip
   {
      return MaterialManager.getIns().getMovieClip("skill_main");
   }
}
