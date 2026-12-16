package modules.petHorse.view
{
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import models.configs.CommonConfig;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetAoyiSkillVo;
   import models.vo.pet.PetAwakeSkillVo;
   import models.vo.pet.PetPerksVo;
   import models.vo.pet.PetSkillConfigVo;
   import models.vo.pet.PetSkillLevVo;
   import models.vo.pet.PetSkillStudyVo;
   import modules.basic.BasicHelp;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class PHSkillView extends PHAbagView
   {
      
      public static const BTN_MAIN_ADD:String = "btn_study";
      
      public static const BTN_PASS_ADD:String = "btn_add";
      
      public static const BTN_REMOVE:String = "btn_remove";
      
      public static const BTN_UPGRADE:String = "btn_upgrade";
      
      public static const BTN_UPGRADE_MAIN:String = "btn_upgrade_main";
      
      private var skillTitle:MovieClip;
      
      private var mcBtns:Vector.<McButton> = new Vector.<McButton>();
      
      private var mcMainBtns:Vector.<McButton> = new Vector.<McButton>();
      
      private var mcMainUpBtns:Vector.<McButton> = new Vector.<McButton>();
      
      private var skillZD:Object;
      
      private var totalNum:int = 0;
      
      private var iconLoad:IconLoad;
      
      public function PHSkillView()
      {
         super();
         this.setPosition(491,93);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("skillPanel");
         super.render();
         skillTitle = mainPanel["skillTitle"];
         skillTitle.gotoAndStop(9);
         createMainSkill();
         createPassSkill();
         help = new BasicHelp(mainPanel);
         iconLoad = new IconLoad();
         iconLoad.x = 290;
         iconLoad.y = 2.5;
         iconLoad.name = "iconLoad";
         mainPanel.addChild(iconLoad);
      }
      
      override public function updateItem() : void
      {
         var _loc1_:PetAwakeSkillVo = null;
         super.updateItem();
         resetSkill(mainSkillMessage,4);
         resetSkill(passiveSkillMessage,10);
         setPassSkill();
         setMainSkill();
         iconLoad.removeChildren();
         help.tip.removeEvent(iconLoad.name);
         if(petInfoVo.configVo.grow == 3)
         {
            _loc1_ = Unify.vo(petItemVo.id,"PetAwakeSkill") as PetAwakeSkillVo;
            iconLoad.load(iconLoad.getIconUrl(_loc1_.icon));
            help.tip.addDisplayEvent(iconLoad.name,0,_loc1_.describe);
         }
      }
      
      private function resetSkill(param1:PropMessage, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:PropBody = null;
         _loc4_ = 0;
         while(_loc4_ < param2)
         {
            _loc3_ = param1.propBodys[_loc4_];
            _loc3_.removeProp();
            if(_loc3_.icon)
            {
               _loc3_.icon.visible = true;
            }
            _loc4_++;
         }
      }
      
      private function setMainSkill() : void
      {
         var _loc7_:Array = null;
         var _loc11_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:SkillConfigVO = null;
         var _loc5_:PropBody = null;
         var _loc12_:int = 0;
         var _loc6_:PetSkillLevVo = null;
         var _loc3_:Object = {};
         skillZD = {};
         if(petInfoVo.isPet)
         {
            if(petItemVo.skill.pet)
            {
               _loc3_ = petItemVo.skill.pet;
            }
            skillTitle.gotoAndStop(9);
         }
         else
         {
            if(petItemVo.skill.horse)
            {
               _loc3_ = petItemVo.skill.horse;
            }
            skillTitle.gotoAndStop(10);
            if(petInfoVo.configVo && petInfoVo.configVo.hetiId > 0)
            {
               skillTitle.gotoAndStop(12);
            }
         }
         Unify.hide(mainSkillMessage.array);
         removeMcBtn(mcMainBtns);
         removeMcBtn(mcMainUpBtns);
         _loc12_ = 0;
         while(_loc12_ < mainSkillMessage.propBodys.length)
         {
            _loc5_ = mainSkillMessage.propBodys[_loc12_];
            if(_loc5_.prop)
            {
               _loc5_.prop.removeEventListener("mouseOver",onSkillMain);
               _loc5_.removeProp();
            }
            _loc12_++;
         }
         var _loc2_:Array = petInfoVo.configVo.skillIds.split(";");
         var _loc4_:PetSkillStudyVo = ItemVoManager.getIns().getConfigVoById(petInfoVo.configVo.petSkillStudyId,"PetSkillStudy") as PetSkillStudyVo;
         if(petInfoVo.isPet)
         {
            _loc7_ = _loc4_.openPetSkillPropId.split(";");
            _loc11_ = _loc4_.openPetSkillpropNum.split(";");
         }
         else
         {
            _loc7_ = _loc4_.openHorseSkillPropId.split(";");
            _loc11_ = _loc4_.openHorseSkillpropNum.split(";");
         }
         var _loc8_:int = int(_loc2_.length);
         _loc9_ = 0;
         while(_loc9_ < _loc8_)
         {
            _loc10_ = ItemVoManager.getIns().getSkillVo(int(_loc2_[_loc9_]));
            _loc5_ = mainSkillMessage.propBodys[_loc9_];
            _loc5_.addProp(new Prop(_loc10_.id));
            _loc5_.prop.skillVo = _loc10_;
            _loc5_.visible = true;
            _loc5_.data = false;
            for(var _loc1_:String in _loc3_)
            {
               if(_loc5_.prop.skillVo.id == int(_loc1_))
               {
                  _loc5_.data = true;
                  _loc5_.prop.data.level = _loc3_[_loc1_];
                  _loc5_.prop.addEventListener("mouseOver",onSkillMain);
               }
            }
            _loc9_++;
         }
         _loc12_ = 0;
         while(_loc12_ < _loc8_)
         {
            _loc5_ = mainSkillMessage.propBodys[_loc12_];
            if(_loc5_.data != true)
            {
               setSkillMcBtn(_loc5_,"btn_study",10,10,mcMainBtns);
               skillZD[_loc5_.prop.skillVo.id] = {
                  "itemId":_loc7_[_loc12_],
                  "num":_loc11_[_loc12_]
               };
            }
            else
            {
               _loc6_ = Unify.vo(_loc5_.prop.skillVo.id + "_" + _loc5_.prop.data.level,"PetSkillLev") as PetSkillLevVo;
               if(_loc6_ && _loc6_.isOpen == 1)
               {
                  setSkillMcBtn(_loc5_,"btn_upgrade_main",2,36,mcMainUpBtns);
               }
            }
            _loc12_++;
         }
         this.setAoyiSkill();
      }
      
      private function setAoyiSkill() : void
      {
         var _loc2_:Object = null;
         var _loc6_:SkillConfigVO = null;
         var _loc3_:PropBody = null;
         var _loc5_:PetAoyiSkillVo = null;
         var _loc4_:PetSkillLevVo = null;
         aoyiSkill.visible = petInfoVo.configVo.aoyiSkill > 0;
         if(aoyiSkill.visible)
         {
            _loc2_ = {};
            if(petInfoVo.isPet)
            {
               _loc2_ = petItemVo.aoyiSkill.pet;
            }
            else
            {
               _loc2_ = petItemVo.aoyiSkill.horse;
            }
            _loc6_ = ItemVoManager.getIns().getSkillVo(petInfoVo.configVo.aoyiSkill);
            _loc3_ = aoyiSkill;
            _loc3_.addProp(new Prop(_loc6_.id));
            _loc3_.prop.skillVo = _loc6_;
            _loc3_.visible = true;
            _loc3_.data = false;
            for(var _loc1_:String in _loc2_)
            {
               if(_loc3_.prop.skillVo.id == int(_loc1_))
               {
                  _loc3_.data = true;
                  _loc3_.prop.data.level = _loc2_[_loc1_];
                  _loc3_.prop.addEventListener("mouseOver",onSkillMain);
               }
            }
            if(_loc3_.data != true)
            {
               setSkillMcBtn(_loc3_,"btn_study",10,10,mcMainBtns);
               _loc5_ = getAoyiSkillVo(petInfoVo.configVo.aoyiSkill);
               skillZD[_loc3_.prop.skillVo.id] = {
                  "itemId":_loc5_.consume_subType,
                  "num":_loc5_.consume_count
               };
            }
            else
            {
               _loc4_ = Unify.vo(_loc3_.prop.skillVo.id + "_" + _loc3_.prop.data.level,"PetSkillLev") as PetSkillLevVo;
               if(_loc4_ && _loc4_.isOpen == 1)
               {
                  setSkillMcBtn(_loc3_,"btn_upgrade_main",2,36,mcMainUpBtns);
               }
            }
         }
      }
      
      private function removeMcBtn(param1:Vector.<McButton>) : void
      {
         var _loc2_:McButton = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = param1[_loc3_];
            _loc2_.removeEvent();
            _loc2_.newRemoveEventListener("event-up",onSkill);
            _loc2_.newRemoveEventListener("event-over",onSkill);
            _loc2_.dispose();
            _loc3_++;
         }
         param1.length = 0;
      }
      
      private function setPassSkill() : void
      {
         var _loc7_:* = null;
         var _loc5_:PropBody = null;
         var _loc4_:int = 0;
         var _loc9_:String = null;
         var _loc11_:PetPerksVo = null;
         var _loc8_:Array = null;
         var _loc10_:Object = null;
         var _loc6_:int = petItemVo.capacity;
         var _loc12_:int = 0;
         removeMcBtn(mcBtns);
         _loc12_ = 0;
         while(_loc12_ < _loc6_)
         {
            _loc5_ = passiveSkillMessage.propBodys[_loc12_];
            _loc5_.icon.visible = false;
            _loc12_++;
         }
         _loc12_ = 0;
         while(_loc12_ < passiveSkillMessage.propBodys.length)
         {
            _loc5_ = passiveSkillMessage.propBodys[_loc12_];
            if(_loc5_.prop)
            {
               _loc5_.prop.removeEventListener("mouseOver",onSkillPass);
               _loc5_.removeProp();
            }
            _loc12_++;
         }
         var _loc3_:Object = {};
         if(petItemVo.skill.passivity)
         {
            _loc3_ = petItemVo.skill.passivity;
         }
         var _loc2_:Array = [];
         for(var _loc1_:String in _loc3_)
         {
            _loc4_ = int(_loc3_[_loc1_]);
            _loc9_ = _loc1_ + "_" + _loc4_;
            _loc11_ = PetHorseManager.getIns().getSkillVoById(_loc9_) as PetPerksVo;
            _loc2_.push(_loc11_);
         }
         Unify.arraySortByParam(_loc2_,"order");
         _loc12_ = 0;
         while(_loc12_ < _loc2_.length)
         {
            _loc11_ = _loc2_[_loc12_];
            _loc8_ = _loc11_.id.split("_");
            _loc1_ = _loc8_[0];
            _loc4_ = int(_loc8_[1]);
            _loc5_ = passiveSkillMessage.propBodys[_loc12_];
            _loc5_.icon.visible = false;
            _loc5_.data = _loc11_;
            _loc5_.addProp(new Prop(int(_loc1_)));
            _loc5_.prop.data.level = _loc4_;
            setSkillMcBtn(_loc5_,"btn_remove",45,-2,mcBtns);
            _loc5_.prop.addEventListener("mouseOver",onSkillPass);
            _loc10_ = Unify.vo(_loc1_,"PetSkill");
            if(_loc4_ < _loc10_.levelMax)
            {
               setSkillMcBtn(_loc5_,"btn_upgrade",2,36,mcBtns);
            }
            _loc12_++;
         }
         _loc12_;
         while(_loc12_ < _loc6_)
         {
            _loc5_ = passiveSkillMessage.propBodys[_loc12_];
            _loc5_.icon.visible = false;
            setSkillMcBtn(_loc5_,"btn_add",14,14,mcBtns);
            _loc12_++;
         }
      }
      
      private function setSkillMcBtn(param1:PropBody, param2:String, param3:int, param4:int, param5:Vector.<McButton>) : void
      {
         var _loc7_:MovieClip = getMovieClip(param2);
         var _loc6_:McButton = new McButton();
         _loc6_.buttonmc = _loc7_;
         _loc6_.name = param2;
         _loc6_.buttonmc.x = param3;
         _loc6_.buttonmc.y = param4;
         _loc6_.addEvent();
         _loc6_.isButtonModel = true;
         _loc6_.newAddEventListener("event-up",onSkill);
         _loc6_.newAddEventListener("event-over",onSkill);
         if(param1.prop)
         {
            _loc6_.data.id = param1.prop.ID;
         }
         else
         {
            _loc6_.data.id = 0;
         }
         if(param1.prop)
         {
            if(param1.prop.skillVo)
            {
               _loc6_.data.level = param1.prop.data.level;
            }
            _loc6_.data.skLve = param1.prop.data.level;
         }
         param1.addChild(_loc6_.buttonmc);
         param5.push(_loc6_);
      }
      
      private function onSkillPass(param1:MouseEvent) : void
      {
         var _loc4_:Prop = param1.currentTarget as Prop;
         var _loc2_:PropBody = _loc4_.parent as PropBody;
         var _loc5_:String = TipsManager.common(_loc2_.data.name + Unify.getLevelFormat(_loc4_.data.level));
         var _loc6_:PetPerksVo = ItemVoManager.getIns().getConfigVoById(_loc2_.data.id,"PetPerks") as PetPerksVo;
         var _loc3_:Array = _loc6_.describe.split("：");
         _loc5_ = _loc5_ + "\n" + _loc3_[0] + petItemVo.petPerks[_loc6_.attributeT1];
         TipsManager.getIns().showSimple(_loc5_,_loc4_);
      }
      
      private function onSkillMain(param1:MouseEvent) : void
      {
         var _loc3_:Prop = param1.currentTarget as Prop;
         var _loc2_:PropBody = _loc3_.parent as PropBody;
         var _loc4_:String = TipsManager.common(_loc3_.skillVo.name + Unify.getLevelFormat(_loc3_.data.level));
         _loc4_ = _loc4_ + "\n" + _loc3_.skillVo.describe;
         TipsManager.getIns().showSimple(_loc4_,_loc3_);
      }
      
      private function onSkill(param1:MoonEvent) : void
      {
         var _loc7_:String = null;
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:PetAoyiSkillVo = null;
         var _loc5_:Number = NaN;
         var _loc4_:McButton = param1.currentTarget as McButton;
         var _loc8_:String = _loc4_.name;
         var _loc2_:int = int(_loc4_.data.id);
         if(param1.type == "event-over")
         {
            switch(_loc8_)
            {
               case "btn_study":
                  _loc7_ = TipsManager.common(getMainSkillTip(_loc2_));
                  break;
               case "btn_add":
                  _loc7_ = TipsManager.common(ItemVoManager.getIns().getTipsContentById(158));
                  break;
               case "btn_remove":
                  _loc7_ = TipsManager.common(ItemVoManager.getIns().getTipsContentById(160));
                  break;
               case "btn_upgrade":
                  _loc7_ = TipsManager.common(getSkillUpgradeTip(_loc2_));
                  break;
               case "btn_upgrade_main":
                  _loc7_ = TipsManager.common(getSkillUpgradeMainTip(_loc2_));
            }
            TipsManager.getIns().showSimple(_loc7_,_loc4_.buttonmc);
         }
         else
         {
            _loc10_ = 1;
            _loc3_ = 1;
            _loc9_ = int(_loc4_.data.skLve);
            if(petInfoVo.isPet)
            {
               _loc10_ = 0;
            }
            TipsManager.getIns().removeTips();
            totalNum = 0;
            if(_loc8_ == "btn_study")
            {
               getMainSkillTip(_loc2_);
            }
            else if(_loc8_ == "btn_upgrade")
            {
               if(getSkillUpgradeTip(_loc2_,petInfoVo.petItemVo.level) == "false")
               {
                  alert(0,"宠物等级不足");
                  return;
               }
            }
            else if(_loc8_ == "btn_upgrade_main")
            {
               _loc3_ = int(_loc4_.data.level);
            }
            _loc6_ = getAoyiSkillVo(_loc2_);
            _loc5_ = 0;
            if(_loc6_)
            {
               _loc5_ = _loc6_.consume_subType;
               if(_loc6_.trainMax > petItemVo.fosterTotalValue)
               {
                  alert(627);
                  return;
               }
            }
            this.newDispatchEvent("event-click",{
               "name":_loc8_,
               "id":_loc2_,
               "consume_subType":_loc5_,
               "totalNum":totalNum,
               "type":_loc10_,
               "level":_loc3_,
               "pet":petInfoVo,
               "skLev":_loc9_
            });
         }
      }
      
      private function getMainSkillTip(param1:Number) : String
      {
         var _loc6_:String = null;
         var _loc3_:Array = null;
         var _loc5_:Array = null;
         var _loc7_:Array = null;
         var _loc10_:int = 0;
         var _loc8_:String = null;
         var _loc9_:PetAoyiSkillVo = null;
         var _loc4_:PetSkillStudyVo = ItemVoManager.getIns().getConfigVoById(petInfoVo.configVo.petSkillStudyId,"PetSkillStudy") as PetSkillStudyVo;
         if(petInfoVo.isPet)
         {
            _loc3_ = _loc4_.petSkillIds.split(";");
            _loc5_ = _loc4_.openPetSkillPropId.split(";");
            _loc7_ = _loc4_.openPetSkillpropNum.split(";");
         }
         else
         {
            _loc3_ = _loc4_.horseSkillIds.split(";");
            _loc5_ = _loc4_.openHorseSkillPropId.split(";");
            _loc7_ = _loc4_.openHorseSkillpropNum.split(";");
         }
         var _loc2_:Boolean = true;
         _loc10_ = 0;
         while(_loc10_ < _loc3_.length)
         {
            if(int(_loc3_[_loc10_]) == param1)
            {
               _loc8_ = ItemVoManager.getIns().getPropName(_loc5_[_loc10_]);
               totalNum = _loc7_[_loc10_];
               _loc6_ = Unify.tip(170,[totalNum,_loc8_]);
               _loc2_ = false;
               break;
            }
            _loc10_++;
         }
         if(_loc2_)
         {
            _loc9_ = getAoyiSkillVo(param1);
            _loc8_ = ItemVoManager.getIns().getPropName(_loc9_.consume_subType);
            totalNum = _loc9_.consume_count;
            _loc6_ = Unify.tip(626,[_loc9_.trainMax,petItemVo.fosterTotalValue,totalNum,_loc8_]);
         }
         return _loc6_;
      }
      
      public function getAoyiSkillVo(param1:int) : PetAoyiSkillVo
      {
         return Unify.vo(petItemVo.id + "_" + param1,"PetAoyiSkill") as PetAoyiSkillVo;
      }
      
      private function getSkillUpgradeMainTip(param1:Number, param2:int = -1) : String
      {
         return "单击打开升级界面";
      }
      
      private function getSkillUpgradeTip(param1:Number, param2:int = -1) : String
      {
         var _loc9_:String = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:Array = null;
         var _loc8_:PetSkillConfigVo = ItemVoManager.getIns().getPetSkillVo(param1);
         var _loc12_:String = ItemVoManager.getIns().getPropName(CommonConfig.petPerksUp);
         var _loc11_:String = ItemVoManager.getIns().getTipsContentById(159);
         var _loc7_:Array = _loc8_.petPerksUpNum.split(";");
         _loc9_ = _loc11_.split("num")[0];
         var _loc3_:Object = {};
         if(petItemVo.skill.passivity)
         {
            _loc3_ = petItemVo.skill.passivity;
         }
         for(var _loc10_:String in _loc3_)
         {
            _loc6_ = int(_loc3_[_loc10_]);
            if(int(_loc10_) == param1)
            {
               _loc5_ = int(_loc7_[_loc6_]);
               break;
            }
         }
         totalNum = _loc5_;
         if(param2 == -1)
         {
            return _loc9_ + (totalNum + "个" + _loc12_ + _loc11_.split("itemId")[1]);
         }
         _loc4_ = _loc8_.petLevel.split(";");
         if(param2 >= _loc4_[_loc6_])
         {
            return "true";
         }
         return "false";
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         clickPropBody = param1.currentTarget as PropBody;
         if(clickPropBody.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(clickPropBody.prop,clickPropBody,tipType);
         }
      }
      
      public function studySkillZD(param1:int) : String
      {
         var _loc5_:String = null;
         var _loc4_:int = 0;
         var _loc8_:PetAoyiSkillVo = null;
         var _loc7_:String = ItemVoManager.getIns().getTipsContentById(176);
         var _loc3_:Boolean = true;
         for(var _loc2_:String in skillZD)
         {
            if(int(_loc2_) == param1)
            {
               _loc5_ = ItemVoManager.getIns().getPropName(skillZD[_loc2_].itemId);
               _loc4_ = int(skillZD[_loc2_].num);
               _loc3_ = false;
               break;
            }
         }
         if(_loc3_)
         {
            _loc8_ = getAoyiSkillVo(param1);
            _loc5_ = ItemVoManager.getIns().getPropName(int(_loc8_.consume_subType));
            _loc4_ = _loc8_.consume_count;
         }
         var _loc6_:String = _loc7_.split("num")[0];
         return _loc6_ + (_loc4_ + "个" + _loc5_ + _loc7_.split("itemId")[1]);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

