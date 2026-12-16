package modules.petQualityUp.view
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetQualityUpVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   
   public class UpRecommendView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var petVos:Array = [];
      
      private var btnHelp:SimpleButton;
      
      private var center:CenterPanel;
      
      private var rebirthTime:Number = -1;
      
      private var attribute:AttributePanel;
      
      private var currPetVo:PetInfoVo;
      
      private var txtTips:TextField;
      
      public function UpRecommendView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("upRecommandPanel");
         super.render();
         center = new CenterPanel(mainPanel["center"]);
         attribute = new AttributePanel(mainPanel["attribute"]);
         attribute.newAddEventListener("event-click",onRight);
         center.newAddEventListener("remove",onCenter);
         center.newAddEventListener("event-click",onCenter);
         initPet();
         this.createItem();
         this.createProp();
         btnHelp = getBtn("btn_help");
         btnHelp.addEventListener("mouseOver",onOver);
         txtTips = this.createTextField(329,466,283,23);
      }
      
      private function onOver(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimple(ItemVoManager.getIns().getTipsContentById(379),btnHelp);
      }
      
      private function onCenter(param1:MoonEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.type == "remove")
         {
            this.removeData();
         }
         else if(param1.type == "event-click")
         {
            _loc2_ = {};
            _loc2_ = attribute.param;
            this.newDispatchEvent("event-click",_loc2_,param1.dataType);
         }
      }
      
      private function onRight(param1:MoonEvent) : void
      {
         updateProp(param1.data);
      }
      
      private function removeData() : void
      {
         rebirthTime = -1;
         center.removeData();
         attribute.removeData();
         txtTips.visible = false;
         removePropBodyAll(propMessage);
      }
      
      private function addData() : void
      {
         txtTips.visible = true;
         center.setData(currPetVo);
         attribute.setData(currPetVo);
         center.update(rebirthTime);
         this.updateProp();
      }
      
      private function initPet() : void
      {
         petVos.length = 0;
         var _loc1_:IIterator = PetHorseManager.getIns().iterator;
         _loc1_.reset();
         while(_loc1_.hasNext())
         {
            petVos.push(_loc1_.next());
         }
         Unify.arraySortByParams(petVos,["isArearPk","fightPower"],true);
      }
      
      protected function createPage() : void
      {
         createNumPageBar(petVos.length,220,528);
      }
      
      private function createProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         propMessage = this.createPropBodyMessage(445,375,1);
         _loc2_ = 0;
         while(_loc2_ < propMessage.propBodys.length)
         {
            _loc1_ = propMessage.propBodys[_loc2_];
            _loc1_.addBg(getMovieClip("propbg"),-14,-14);
            _loc2_++;
         }
         mainPanel.addChild(propMessage);
      }
      
      private function updateProp(param1:Object = null) : void
      {
         var _loc2_:String = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:ItemVo = null;
         var _loc5_:ConsumeVo = null;
         var _loc3_:PropBody = null;
         removePropBodyAll(propMessage);
         if(rebirthTime >= 0)
         {
            return;
         }
         if(param1)
         {
            _loc2_ = Unify.getIdValue(currPetVo.petItemVo.id,param1.id);
         }
         else
         {
            _loc2_ = Unify.getIdValue(currPetVo.petItemVo.id,currPetVo.petItemVo.id);
         }
         var _loc8_:PetQualityUpVo = ItemVoManager.getIns().getConfigVoById(_loc2_,"PetQualityUp") as PetQualityUpVo;
         if(_loc8_)
         {
            _loc7_ = _loc8_.consume_subType;
            _loc4_ = _loc8_.consume_count;
            _loc6_ = new ItemVo(_loc7_,0);
            _loc5_ = ConsumeManager.getIns().getConsumeVoById(_loc7_,_loc4_);
            _loc3_ = propMessage.propBodys[0];
            _loc3_.addPropByItemVo(_loc6_);
            _loc3_.addFenShu(_loc5_.numFormat,_loc5_.colorItem);
            addPropBodyEvent(propMessage);
            txtTips.text = _loc8_.describe;
         }
      }
      
      private function createItem() : void
      {
         var _loc1_:Item = null;
         var _loc2_:int = 0;
         onePageNum = 6;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(getMovieClip("listItem"));
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,1,1,99,90);
         createPage();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(rebirthTime == -1)
         {
            currPetVo = param1.data as PetInfoVo;
            this.addData();
         }
         else if(rebirthTime == 0)
         {
            alert(0,"已经有宠物上推荐");
         }
         else
         {
            alert(0,"请先领取转生后的宠物");
         }
      }
      
      public function startUpdate(param1:Object) : void
      {
         this.rebirthTime = int(param1) - 1;
         this.initPet();
         this.createPage();
         this.updateProp();
         if(param1 >= 0)
         {
            center.updown(param1);
            attribute.updown(param1);
         }
         else
         {
            this.removeData();
            attribute.getMainPanel().visible = true;
         }
      }
      
      public function updateUpdown(param1:Object) : void
      {
         attribute.updateUpdown(param1.cond);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.setData(petVos[_loc3_]);
               _loc2_.visible = true;
            }
            _loc4_++;
         }
      }
      
      public function showRecommand(param1:Object) : void
      {
         var _loc3_:Object = param1.cond;
         var _loc2_:Object = param1.password;
         rebirthTime = param1.rebirthTime;
         currPetVo = PetHorseManager.getIns().getPetInfoVoByData(param1.pet);
         center.setData(currPetVo);
         attribute.setData(currPetVo);
         center.update(rebirthTime);
         attribute.update(_loc3_,true);
         if(rebirthTime > 0)
         {
            attribute.getMainPanel().visible = false;
         }
         this.updateProp();
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(center)
         {
            _loc2_ = 0;
            while(_loc2_ < items.length)
            {
               _loc1_ = items[_loc2_];
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            items = null;
            center.newRemoveEventListener("remove",onCenter);
            center.newRemoveEventListener("event-click",onCenter);
            center.dispose();
            center = null;
            attribute.dispose();
            attribute = null;
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.display.Sprite;
import flash.events.Event;
import flash.events.MouseEvent;
import flash.text.TextField;
import flash.utils.clearTimeout;
import flash.utils.setTimeout;
import models.managers.UserModelManager;
import models.vo.PetConfigVO;
import models.vo.pet.PetInfoVo;
import models.vo.pet.PetItemVo;
import models.vo.pet.PetLabelVo;
import modules.abc.TextAttrManager;
import modules.petQualityUp.view.PetItem;
import modules.utils.CreateComponent;
import modules.utils.PetDisplay;
import modules.utils.Unify;
import org.moon.ListBar;
import org.moon.TipsManager;
import org.moon.basic.BasicUI;
import org.moon.event.MoonEvent;

class Item extends PetItem
{
   
   public function Item(param1:MovieClip)
   {
      super(param1);
      icon.gotoAndStop(1);
   }
   
   override protected function setStatus() : void
   {
      icon.gotoAndStop(1);
      super.setStatus();
      if(petInfoVo.isFight)
      {
         btn.visible = false;
         icon.visible = true;
         icon.gotoAndStop(3);
      }
   }
}

class PetDo extends PetItem
{
   
   public function PetDo(param1:MovieClip)
   {
      super(param1);
   }
   
   override public function setData(param1:Object) : void
   {
      petInfoVo = param1 as PetInfoVo;
      this.showHide(true);
   }
   
   public function showHide(param1:Boolean) : void
   {
      this.sex.visible = this.star.visible = param1;
      if(this.txtName)
      {
         this.txtName.visible = param1;
      }
      if(this.btn)
      {
         this.btn.visible = param1;
      }
      if(this.icon)
      {
         this.icon.visible = param1;
      }
   }
   
   public function removeData() : void
   {
      petInfoVo = null;
      this.showHide(false);
   }
}

class CenterPanel extends PetDo
{
   
   private var petTip:MovieClip;
   
   private var copy:MovieClip;
   
   private var txtId:TextField;
   
   private var btnRemove:SimpleButton;
   
   private var petDisplay:PetDisplay;
   
   private var timeId:Number;
   
   public function CenterPanel(param1:MovieClip)
   {
      super(param1);
   }
   
   override protected function initView() : void
   {
      txtName = this.createTextField(130,371,302,23);
      this.mainPanel.addChild(txtName);
      btn = createMcMoreButton("btn");
      btnRemove = addBtnEventByName("btnRemove");
      container = mainPanel["container"];
      copy = mainPanel["copy"];
      sex = mainPanel["sex"];
      star = mainPanel["star"];
      icon = mainPanel["icon"];
      this.showHide(false);
      copy.visible = false;
      btnRemove.visible = false;
      txtId = this.createTextField(66,2,112,23);
      txtId.text = "" + UserModelManager.getIns().getCurretPlayerInfo()._id;
      copy.addChild(txtId);
      copy.btn.addEventListener("click",onCopy);
      petTip = mainPanel["petTip"];
      petTip.alpha = 0;
      petTip.addEventListener("mouseOver",onOver);
      petDisplay = new PetDisplay();
      container.addChild(petDisplay);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("remove");
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      var _loc2_:PetItemVo = petInfoVo.petItemVo;
      sex.gotoAndStop(_loc2_.sex);
      star.gotoAndStop(_loc2_.quality);
      btn.currentPage = 0;
      this.createRole();
   }
   
   public function update(param1:Number) : void
   {
      btn.currentPage = 0;
      if(param1 == 0)
      {
         btn.currentPage = 1;
      }
      else if(param1 > 0)
      {
         btn.currentPage = 2;
      }
      btnRemove.visible = false;
      this.showIcon();
   }
   
   public function updown(param1:Object) : void
   {
      btn.currentPage = int(param1);
      btnRemove.visible = false;
      this.showIcon();
   }
   
   private function showIcon() : void
   {
      icon.visible = btn.currentPage == 1;
      copy.visible = icon.visible;
   }
   
   private function createRole() : void
   {
      petDisplay.create(petInfoVo);
   }
   
   protected function onCopy(param1:MouseEvent) : void
   {
      Unify.copyString(txtId.text);
   }
   
   override protected function onOver(param1:MouseEvent) : void
   {
      if(petInfoVo)
      {
         TipsManager.getIns().showPetTips(petInfoVo,petTip);
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var e:MoonEvent = param1;
      if(btn.currentPage == 0)
      {
         btn.buttonIsEnabled(false);
         timeId = setTimeout((function():*
         {
            var back:Function;
            return back = function():void
            {
               btn.buttonIsEnabled(true);
            };
         })(),3000);
      }
      this.newDispatchEvent("event-click",petInfoVo,btn.currentPage);
   }
   
   override public function removeData() : void
   {
      super.removeData();
      petDisplay.removePet();
      btnRemove.visible = false;
   }
   
   override public function dispose() : void
   {
      clearTimeout(timeId);
      if(petTip)
      {
         petTip.removeEventListener("mouseOver",onOver);
         copy.btn.removeEventListener("click",onCopy);
         petTip = null;
         copy = null;
      }
      super.dispose();
   }
}

class AttributePanel extends PetDo
{
   
   private var cond:Object;
   
   private var tm:TextAttrManager;
   
   private var mask:Sprite;
   
   private var listBar:ListBar;
   
   private var index:int = 0;
   
   private var btnmc:MovieClip;
   
   private var configVo:PetConfigVO;
   
   private var petLabelVo:PetLabelVo;
   
   private var physicalMax:int;
   
   private var boneMax:int;
   
   private var capacityMax:int;
   
   private var hpQualificationMax:int;
   
   private var reHpQualificationMax:int;
   
   private var atkQualificationMax:int;
   
   private var defQualificationMax:int;
   
   private var targetId:int;
   
   public function AttributePanel(param1:MovieClip)
   {
      super(param1);
      btnmc = param1["btn_gh"];
      btnmc.stop();
   }
   
   override protected function initView() : void
   {
      var _loc2_:int = 0;
      var _loc1_:TextField = null;
      txtName = this.createTextField(8,60,147,28,"left",20,0);
      this.mainPanel.addChild(txtName);
      sex = mainPanel["sex"];
      star = mainPanel["star"];
      this.showHide(false);
      tm = new TextAttrManager(this.mainPanel);
      tm.petUpRecommand(60,126);
      _loc2_ = 0;
      while(_loc2_ < tm.txts.length)
      {
         _loc1_ = tm.txts[_loc2_];
         if(_loc1_.selectable)
         {
            _loc1_.addEventListener("change",onChange);
         }
         _loc2_++;
      }
      mask = BasicUI.getRect(200,500,0);
      mask.alpha = 0;
      mainPanel.addChild(mask);
   }
   
   private function onChange(param1:Event) : void
   {
      var _loc2_:TextField = param1.currentTarget as TextField;
      if(_loc2_ != tm.password)
      {
         if(_loc2_.text == "" || _loc2_.text == "0")
         {
            _loc2_.text = "1";
         }
         else
         {
            this.setValueMax(_loc2_,tm.physical,physicalMax);
            this.setValueMax(_loc2_,tm.bone,boneMax);
            this.setValueMax(_loc2_,tm.capacity,capacityMax);
            this.setValueMax(_loc2_,tm.hpQualification,hpQualificationMax);
            this.setValueMax(_loc2_,tm.reHpQualification,reHpQualificationMax);
            this.setValueMax(_loc2_,tm.atkQualification,atkQualificationMax);
            this.setValueMax(_loc2_,tm.defQualification,defQualificationMax);
         }
      }
   }
   
   private function setValueMax(param1:TextField, param2:TextField, param3:int) : void
   {
      if(param1 == param2)
      {
         if(int(param1.text) > param3)
         {
            param1.text = "" + param3;
         }
      }
   }
   
   private function createListBar() : void
   {
      var _loc1_:Array = null;
      index = 0;
      petLabelVo = Unify.vo(petInfoVo.configVo.id,"PetLabel") as PetLabelVo;
      if(petLabelVo)
      {
         _loc1_ = petLabelVo.petNames;
         listBar = CreateComponent.createListBar(listBar,_loc1_,onListBar,btnmc,16,64);
         mainPanel.addChild(listBar);
      }
   }
   
   private function onListBar(param1:MoonEvent) : void
   {
      index = int(param1.data);
      targetId = petLabelVo.petLabels[index];
      configVo = Unify.vo(targetId) as PetConfigVO;
      this.updateConfig();
      this.newDispatchEvent("event-click",configVo);
   }
   
   override public function setData(param1:Object) : void
   {
      super.setData(param1);
      this.createListBar();
      var _loc2_:PetItemVo = petInfoVo.petItemVo;
      sex.gotoAndStop(3 - _loc2_.sex);
      star.gotoAndStop(_loc2_.quality);
      this.update(_loc2_);
      configVo = petInfoVo.configVo;
      this.updateConfig();
   }
   
   private function updateConfig() : void
   {
      tm.scope_physical.text = scope(configVo.physical);
      tm.scope_bone.text = scope(configVo.bone);
      tm.scope_capacity.text = scope(configVo.capacity);
      tm.scope_hpQualification.text = scope(configVo.hpQualification);
      tm.scope_reHpQualification.text = scope(configVo.reHpQualification);
      tm.scope_atkQualification.text = scope(configVo.atkQualification);
      tm.scope_defQualification.text = scope(configVo.defQualification);
      physicalMax = scopeMax(configVo.physical);
      boneMax = scopeMax(configVo.bone);
      capacityMax = scopeMax(configVo.capacity);
      hpQualificationMax = scopeMax(configVo.hpQualification);
      reHpQualificationMax = scopeMax(configVo.reHpQualification);
      atkQualificationMax = scopeMax(configVo.atkQualification);
      defQualificationMax = scopeMax(configVo.defQualification);
      this.resetText(tm.physical,physicalMax);
      this.resetText(tm.bone,boneMax);
      this.resetText(tm.capacity,capacityMax);
      this.resetText(tm.hpQualification,hpQualificationMax);
      this.resetText(tm.reHpQualification,reHpQualificationMax);
      this.resetText(tm.atkQualification,atkQualificationMax);
      this.resetText(tm.defQualification,defQualificationMax);
   }
   
   private function resetText(param1:TextField, param2:int) : void
   {
      if(int(param1.text) > param2)
      {
         param1.text = "" + param2;
      }
   }
   
   private function scopeMax(param1:String) : int
   {
      return int(param1.split(";")[1]);
   }
   
   private function scope(param1:String) : String
   {
      return "（1-" + scopeMax(param1) + "）";
   }
   
   public function updown(param1:Object) : void
   {
      var _loc3_:String = null;
      var _loc2_:int = 0;
      mask.visible = param1 == 1;
      btnmc.visible = !mask.visible;
      if(listBar)
      {
         if(btnmc.visible == false)
         {
            if(cond.hasOwnProperty("id"))
            {
               _loc3_ = Unify.vo(cond.id).name;
               _loc2_ = int(listBar.data.indexOf(_loc3_));
               listBar.updateIndex(_loc2_);
            }
         }
         else
         {
            listBar.updateIndex(0);
         }
      }
   }
   
   public function updateUpdown(param1:Object) : void
   {
      this.cond = param1;
   }
   
   public function update(param1:Object, param2:Boolean = false) : void
   {
      this.cond = param1;
      targetId = param1.id || petInfoVo.configVo.id;
      tm.physical.text = "" + param1.physical;
      tm.bone.text = "" + param1.bone;
      tm.capacity.text = "" + param1.capacity;
      tm.hpQualification.text = "" + param1.hpQualification;
      tm.reHpQualification.text = "" + param1.reHpQualification;
      tm.atkQualification.text = "" + param1.atkQualification;
      tm.defQualification.text = "" + param1.defQualification;
      if(param2)
      {
         tm.password.text = "" + param1.password;
      }
      mask.visible = param2;
      updown(mask.visible ? 1 : 0);
   }
   
   public function get param() : Object
   {
      return {
         "entityId":petInfoVo.petItemVo.entityId,
         "petId":petInfoVo.petItemVo.id,
         "targetId":targetId,
         "cond":{
            "physical":tm.physical.text,
            "bone":tm.bone.text,
            "capacity":tm.capacity.text,
            "hpQualification":tm.hpQualification.text,
            "reHpQualification":tm.reHpQualification.text,
            "atkQualification":tm.atkQualification.text,
            "defQualification":tm.defQualification.text,
            "password":tm.password.text,
            "id":targetId
         }
      };
   }
   
   private function showHide(param1:Boolean) : void
   {
      sex.visible = star.visible = param1;
   }
   
   override public function removeData() : void
   {
      super.removeData();
      tm.setTextEmpty();
   }
   
   override public function dispose() : void
   {
      var _loc2_:int = 0;
      var _loc1_:TextField = null;
      if(tm)
      {
         _loc2_ = 0;
         while(_loc2_ < tm.txts.length)
         {
            _loc1_ = tm.txts[_loc2_];
            if(_loc1_.selectable)
            {
               _loc1_.removeEventListener("change",onChange);
            }
            _loc2_++;
         }
         tm.dispose();
         tm = null;
      }
      super.dispose();
   }
}
