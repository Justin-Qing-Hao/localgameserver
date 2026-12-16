package modules.refine.view
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.EquipmentVo;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class RecastView extends AbcRefineView
   {
      
      private var txtName:TextField;
      
      private var items:Array = [];
      
      private var skills:Array = [];
      
      private var skillNameBg:MovieClip;
      
      private var currItem:Item;
      
      public function RecastView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("recastPanel");
         super.render();
         this.createProp();
         this.createItem();
      }
      
      private function createProp() : void
      {
         var _loc5_:int = 0;
         var _loc1_:PropBody = null;
         var _loc3_:Bitmap = null;
         var _loc2_:SkillItem = null;
         onePageNum = 2;
         propMessage = createPropBodyMessage(0,0,onePageNum,onePageNum);
         LayoutManager.displayRankPart(propMessage.array,[1,1,0,0,322,109],[1,1,0,0,322,192]);
         var _loc4_:Array = ["装备","技能","技能","技能"];
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc5_];
            _loc1_.data = _loc5_;
            _loc1_.addEquipName(_loc4_[_loc5_]);
            _loc5_++;
         }
         _loc5_ = 1;
         while(_loc5_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc5_];
            _loc1_.removeIcon();
            _loc3_ = this.getBitmap("lock");
            _loc3_.name = "lock";
            _loc3_.x = _loc3_.y = 10;
            _loc1_.addChild(_loc3_);
            _loc5_++;
         }
         skillNameBg = this.getMc("skillNameBg");
         skillNameBg.addChild(createTitleText(21,4,78,"",807));
         skillNameBg.visible = false;
         _loc5_ = 1;
         while(_loc5_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc5_];
            _loc2_ = new SkillItem(_loc1_);
            _loc2_.newAddEventListener("event-click",onSkill);
            skills.push(_loc2_);
            _loc5_++;
         }
      }
      
      protected function onSkill(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_["entityId"] = itemVo.entityId;
         this.newDispatchEvent("event-up",_loc2_);
      }
      
      protected function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("change",onClick);
            _loc1_.newAddEventListener("cancel",onCancel);
            _loc1_.setIndex(_loc2_);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,7,7,163,321);
         Unify.hide(items);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         currItem = param1.currentTarget as Item;
         var _loc2_:Object = param1.data;
         _loc2_["entityId"] = itemVo.entityId;
         this.newDispatchEvent("change",_loc2_);
      }
      
      protected function onCancel(param1:Object) : void
      {
         this.newDispatchEvent("cancel");
      }
      
      override protected function showProp() : void
      {
         removePropBodyAll(propMessage);
         skillNameBg.visible = itemVo != null;
         if(itemVo == null)
         {
            Unify.hide(items);
            this.clearSkill();
            return;
         }
         Unify.show(items);
         var _loc1_:PropBody = propMessage.propBodys[0];
         _loc1_.addPropByItemVo(itemVo);
         _loc1_.icon.visible = false;
         addPropBodyEvent(propMessage);
         setItemData();
      }
      
      protected function clearSkill() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < skills.length)
         {
            SkillItem(skills[_loc1_]).clear();
            _loc1_++;
         }
      }
      
      protected function setItemData() : void
      {
         var _loc3_:int = 0;
         var _loc2_:EquipmentVo = itemVo.configVo as EquipmentVo;
         var _loc1_:Array = _loc2_.recastAttr.split(";");
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            items[_loc3_].setData(_loc1_[_loc3_],itemVo);
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < skills.length)
         {
            SkillItem(skills[_loc3_]).setData(itemVo);
            _loc3_++;
         }
         if(currItem)
         {
            currItem.checkHasItem();
         }
      }
   }
}

import com.wdcgame.engine.model.SkillConfigVO;
import com.ywxgame.models.manager.ConsumeManager;
import com.ywxgame.models.vo.ConsumeVo;
import flash.display.DisplayObject;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.geom.Point;
import flash.text.TextField;
import models.vo.module.EquRecastExpVo;
import models.vo.module.EquRecastVo;
import models.vo.module.EquipmentVo;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import models.vo.refine.EquRecastOpenVo;
import modules.abc.AttrManager;
import modules.basic.BasicHelp;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;
import org.moon.sun.McProgressRectBar;

class Item extends BasicView
{
   
   private var progress:MovieClip;
   
   private var txtLevel:TextField;
   
   private var txtAttr:TextField;
   
   private var txtExp:TextField;
   
   private var vo:EquRecastVo;
   
   private var cvo:ConsumeVo;
   
   private var btnStart:SimpleButton;
   
   private var btnCancel:SimpleButton;
   
   private var progressBar:McProgressRectBar;
   
   private var isMax:Boolean;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = addMovieClipAt("recast_item");
      progress = this.getMc("progress");
      propMessage = createPropBodyMessage(29,101,1);
      progressBar = new McProgressRectBar();
      progressBar.progressmc = progress;
      progressBar.value = 0;
      txtLevel = this.createTextField(53,12,15,25,"center",18,16776960);
      txtAttr = this.createTextField(21,48,76,23,"center",16);
      txtExp = this.createTextField(31,75,61,21,"center",14);
      txtLevel.name = "level";
      mainPanel.addChild(txtLevel);
      help = new BasicHelp(mainPanel);
      btnStart = this.addBtnEventByName("btnStart");
      btnCancel = this.addBtnEventByName("btnCancel");
      btnCancel.visible = false;
   }
   
   public function setIndex(param1:int) : void
   {
      progress.gotoAndStop(param1 + 1);
   }
   
   public function setData(param1:String, param2:ItemVo) : void
   {
      var _loc14_:int = 0;
      var _loc13_:Array = null;
      var _loc6_:int = 0;
      var _loc4_:EquRecastExpVo = null;
      var _loc3_:Object = param2.recast[param1];
      var _loc11_:int = 0;
      var _loc5_:int = 0;
      var _loc9_:int = 0;
      if(_loc3_)
      {
         _loc11_ = int(_loc3_.level);
         _loc5_ = int(_loc3_.add);
         _loc9_ = int(_loc3_.exp);
      }
      var _loc10_:EquipmentVo = Unify.vo(param2.id) as EquipmentVo;
      var _loc7_:String = _loc10_.part + "_" + _loc10_.roleConditions + "_" + param1 + "_" + _loc11_;
      vo = Unify.vo(_loc7_,"EquRecast");
      var _loc12_:PropBody = propMessage.propBodys[0];
      if(vo)
      {
         this.removePropBodyAll(propMessage);
         cvo = ConsumeManager.getIns().getShowValues(vo)[0];
         _loc12_.addPropByItemVo(new ItemVo(Number(vo.consume_subType)));
         _loc12_.addFenShu(cvo.numFormat,cvo.colorItem);
         this.addPropBodyEvent(propMessage);
      }
      this.txtLevel.text = String(_loc11_);
      this.txtAttr.text = AttrManager.attributeToName(param1) + "+" + _loc5_;
      var _loc8_:EquRecastExpVo = Unify.vo(_loc11_ + 1,"EquRecastExp");
      isMax = _loc8_ ? _loc8_.isOpen == 0 : true;
      btnStart.visible = !isMax;
      _loc12_.visible = !isMax;
      if(isMax)
      {
         this.txtExp.text = "满级";
         progressBar.value = 1;
      }
      else
      {
         _loc14_ = _loc8_.exp;
         _loc13_ = Unify.vos("EquRecastExp");
         _loc6_ = _loc11_;
         while(_loc6_ <= _loc11_)
         {
            _loc4_ = _loc13_[_loc6_];
            _loc9_ -= _loc4_.exp;
            _loc14_ -= _loc4_.exp;
            _loc6_++;
         }
         this.txtExp.text = _loc9_ + "/" + _loc14_;
         progressBar.value = _loc9_ / _loc14_;
      }
      help.tip.removeAll();
      help.tip.addDisplayEvent("level",0,Unify.tip(804,_loc11_));
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      var _loc2_:Point = null;
      var _loc3_:String = param1.currentTarget.name;
      if(_loc3_ == "btnStart")
      {
         if(cvo.hasItem)
         {
            btnStart.scaleX = 0;
            btnCancel.visible = true;
            _loc2_ = btnCancel.parent.localToGlobal(new Point(btnCancel.x,btnCancel.y));
            btnCancel.x = _loc2_.x;
            btnCancel.y = _loc2_.y;
            this.stage.addChild(btnCancel);
            this.newDispatchEvent("change",{"attr":vo.attributeT});
         }
         else
         {
            alert(0,"道具不足");
         }
      }
      else
      {
         cancel();
      }
   }
   
   public function checkHasItem() : void
   {
      if(!cvo.hasItem)
      {
         cancel();
      }
      else if(isMax)
      {
         cancel();
      }
   }
   
   protected function cancel() : void
   {
      btnStart.scaleX = 1;
      btnCancel.visible = false;
      mainPanel.addChild(btnCancel);
      btnCancel.x = btnStart.x + 8;
      btnCancel.y = btnStart.y;
      this.newDispatchEvent("cancel");
   }
   
   override public function dispose() : void
   {
      vo = null;
      this.removeBtnEventByName("btnStart");
      super.dispose();
   }
}

class SkillItem extends BasicView
{
   
   private var propBody:PropBody;
   
   private var lock:DisplayObject;
   
   private var mcBtn:McButton;
   
   private var skillVo:SkillConfigVO;
   
   private var isActive:Boolean;
   
   private var nextLeveMax:int = 1;
   
   private var pos:int = 0;
   
   public function SkillItem(param1:PropBody)
   {
      super();
      this.propBody = param1;
      lock = param1.getChildByName("lock");
      var _loc2_:MovieClip = MaterialManager.getIns().getMovieClip("btn_upgrade_arrow");
      param1.parent.addChild(_loc2_);
      _loc2_.x = param1.x + 35;
      _loc2_.y = param1.y + 35;
      mcBtn = new McButton();
      mcBtn.buttonmc = _loc2_;
      addMcBtnEvent(mcBtn);
      mcBtn.buttonmc.visible = false;
   }
   
   override protected function addMcBtnEvent(param1:McButton) : void
   {
      param1.addEvent();
      param1.isButtonModel = true;
      param1.newAddEventListener("event-down",onMoonHandler);
      param1.newAddEventListener("event-over",onMoonHandler);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:int = 0;
      if(param1.type == "event-over")
      {
         _loc2_ = isActive ? 806 : 805;
         TipsManager.getIns().showSimple(Unify.tip(_loc2_,nextLeveMax),mcBtn.buttonmc);
      }
      else
      {
         this.newDispatchEvent("event-click",{"index":pos});
         TipsManager.getIns().removeTips();
      }
   }
   
   public function setData(param1:ItemVo) : void
   {
      var _loc5_:Object = null;
      var _loc6_:EquipmentVo = param1.configVo as EquipmentVo;
      var _loc10_:EquRecastOpenVo = Unify.vo(_loc6_.part + "_" + _loc6_.roleConditions,"EquRecastOpen");
      var _loc4_:Object = param1.recastSkill;
      pos = Number(propBody.data) - 1;
      var _loc8_:Array = _loc10_["recastLevAll_" + pos].split(";");
      var _loc3_:Array = _loc10_["skillId_" + pos].split(";");
      var _loc7_:int = -1;
      nextLeveMax = _loc8_[0];
      for(var _loc9_:String in _loc4_)
      {
         _loc5_ = _loc4_[_loc9_];
         if(_loc5_)
         {
            for each(var _loc2_:String in _loc3_)
            {
               if(_loc5_.skillId == _loc2_)
               {
                  _loc7_ = Number(_loc2_);
                  nextLeveMax = _loc8_[_loc5_.level];
               }
            }
         }
      }
      isActive = _loc7_ > 0;
      _loc7_ = int(isActive ? _loc7_ : _loc3_[0]);
      propBody.addProp(new Prop(_loc7_));
      this.addPBEvent(propBody);
      skillVo = ItemVoManager.getIns().getSkillVo(_loc7_);
      lock.visible = false;
      this.imageIsGray(propBody.prop,!isActive);
      mcBtn.buttonmc.visible = nextLeveMax > 0;
   }
   
   override protected function showTipsManager(param1:PropBody) : void
   {
      TipsManager.getIns().showSimple(skillVo.name + ":\n" + skillVo.describe,param1);
   }
   
   public function clear() : void
   {
      lock.visible = true;
      mcBtn.buttonmc.visible = false;
   }
}
