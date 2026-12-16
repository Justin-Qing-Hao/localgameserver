package modules.monsterCard
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.MCardManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import dragonBones.events.AnimationEvent;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MonsterCardLevelVo;
   import models.vo.module.MonsterCardVo;
   import models.vo.players.ItemVo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import viewers.component.ManDisplay;
   
   public class MonsterCardModule extends BasicModule
   {
      
      private var roleDisplay:ManDisplay;
      
      private var btn_activity:SimpleButton;
      
      private var btn_upgrade:SimpleButton;
      
      private var cardVo:MonsterCardVo;
      
      private var attrPanel:AttrPanel;
      
      private var propMessage2:PropMessage;
      
      private var isActivityCard:Boolean;
      
      private var txtMax:TextField;
      
      public var mcardLevelId:String;
      
      public function MonsterCardModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.btn_activity = this.getBtn("btn_activity");
         this.btn_upgrade = this.getBtn("btn_upgrade");
         this.btn_upgrade.y = this.btn_activity.y;
         this.attrPanel = new AttrPanel(this.mainPanel);
         this.createPropMessage();
         this.txtMax = this.createTitleText(470,505,189,"当前版本已达到最高级",614,"center",18,16777215);
         this.help = new BasicHelp(this.mainPanel);
         this.help.setHelpTipId(613);
      }
      
      private function createPropMessage() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PropBody = null;
         this.propMessage = this.createPropBodyMessage(566,416,5,5,2);
         this.propMessage2 = this.createPropBodyMessage(582,501,2,2,40);
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = this.propMessage2.propBodys[_loc2_];
            _loc1_.addBg(this.getMovieClip("propBodyBg"),-17,-17);
            _loc2_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         this.cardVo = param1 as MonsterCardVo;
         this.createRole(this.cardVo.id);
         this.attrPanel.setData(this.cardVo);
         this.update();
      }
      
      public function update() : void
      {
         this.isActivityCard = MCardManager.getIns().getBossLevel(this.cardVo.id);
         this.mcardLevelId = this.cardVo.id + "_" + MCardManager.getIns().getBossLevel(this.cardVo.id);
         this.updatePropMessage();
         this.updateButton();
         this.attrPanel.update();
         this.updateRole();
      }
      
      private function updateButton() : void
      {
         this.btn_upgrade.visible = this.isActivityCard;
         this.btn_activity.visible = !this.isActivityCard;
         this.createMaxLevel();
      }
      
      protected function updatePropMessage() : void
      {
         var _loc8_:int = 0;
         var _loc1_:PropBody = null;
         var _loc7_:SkillConfigVO = null;
         var _loc4_:Vector.<ConsumeVo> = undefined;
         var _loc3_:ConsumeVo = null;
         var _loc2_:ItemVo = null;
         this.removePropBodyAll(this.propMessage);
         this.removePropBodyAll(this.propMessage2);
         Unify.hide(this.propMessage.array);
         Unify.hide(this.propMessage2.array);
         var _loc5_:int = int(this.cardVo.skills.length);
         _loc8_ = 0;
         while(_loc8_ < _loc5_)
         {
            _loc1_ = this.propMessage.propBodys[_loc8_];
            _loc7_ = ItemVoManager.getIns().getSkillVo(int(this.cardVo.skills[_loc8_]));
            _loc1_.addProp(new Prop(_loc7_.id));
            _loc1_.prop.skillVo = _loc7_;
            _loc1_.visible = true;
            _loc8_++;
         }
         this.propMessage.setCenterRank(_loc5_);
         this.addPropBodyEvent(propMessage);
         var _loc6_:MonsterCardLevelVo = MCardManager.getIns().getMonsterCardLevelVo(this.cardVo.id);
         if(_loc6_)
         {
            _loc4_ = ConsumeManager.getIns().getShowValues(_loc6_);
            _loc5_ = int(_loc4_.length);
            _loc8_ = 0;
            while(_loc8_ < _loc5_)
            {
               _loc3_ = _loc4_[_loc8_];
               _loc2_ = new ItemVo(_loc3_.id);
               _loc1_ = propMessage2.propBodys[_loc8_];
               _loc1_.visible = true;
               _loc1_.addPropByItemVo(_loc2_);
               _loc1_.addFenShu(_loc3_.numFormat,_loc3_.colorItem);
               _loc8_++;
            }
            this.propMessage2.setCenterRank(_loc5_);
            this.addPropBodyEvent(propMessage2);
         }
         this.createMaxLevel();
      }
      
      private function createMaxLevel() : void
      {
         var _loc1_:int = MCardManager.getIns().getBossLevel(this.cardVo.id);
         var _loc2_:Boolean = _loc1_ >= this.cardVo.levelMax;
         this.txtMax.visible = _loc2_;
         if(_loc2_)
         {
            this.btn_activity.visible = this.btn_upgrade.visible = false;
         }
         if(_loc2_)
         {
            Unify.hide(this.propMessage2.array);
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc3_:Prop = null;
         var _loc4_:String = null;
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop.skillVo == null)
         {
            super.onMousePropHandler(param1);
            return;
         }
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            _loc3_ = _loc2_.prop;
            _loc4_ = TipsManager.common(_loc3_.skillVo.name);
            _loc4_ = _loc4_ + "\n" + _loc3_.skillVo.describe;
            TipsManager.getIns().showSimple(_loc4_,_loc3_);
         }
      }
      
      protected function removeRole() : void
      {
         if(roleDisplay)
         {
            if(roleDisplay.gameObject && this.contains(roleDisplay.gameObject))
            {
               this.removeChild(roleDisplay.gameObject);
            }
            roleDisplay.Destroy();
            roleDisplay = null;
         }
      }
      
      protected function createRole(param1:int) : void
      {
         removeRole();
         roleDisplay = new ManDisplay(param1,UserVO.buildFormConfigVo(ManModelManager.getIns().getManById(param1)),570,360);
         roleDisplay.backUserManFun = updateRole;
         setNoMouseEvent(roleDisplay.gameObject);
         this.addChild(roleDisplay.gameObject);
      }
      
      protected function updateRole(param1:* = null) : void
      {
         this.imageIsGray(roleDisplay.gameObject,!isActivityCard);
         if(roleDisplay.animator)
         {
            if(isActivityCard)
            {
               roleDisplay.animator.Resume();
            }
            else
            {
               roleDisplay.animator.Pause();
            }
         }
      }
      
      protected function onPlayComplete(param1:AnimationEvent) : void
      {
         var _loc2_:DragonBoneAnimator = roleDisplay.animator as DragonBoneAnimator;
         _loc2_.armature.removeEventListener("complete",onPlayComplete);
         roleDisplay.animator.Play("idle");
      }
      
      public function playSkill() : void
      {
         var _loc2_:String = null;
         var _loc1_:DragonBoneAnimator = null;
         if(roleDisplay)
         {
            _loc2_ = "skill" + Math.ceil(Math.random() * 3);
            roleDisplay.animator.Play(_loc2_);
            _loc1_ = roleDisplay.animator as DragonBoneAnimator;
            _loc1_.armature.addEventListener("complete",onPlayComplete);
         }
      }
      
      override public function dispose() : void
      {
         this.removeRole();
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.MCardManager;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.MonsterCardVo;
import modules.basic.BasicView;
import modules.utils.prop.PropColor;
import org.moon.TextManager;

class AttrPanel extends BasicView
{
   
   private var survival:MovieClip;
   
   private var atk:MovieClip;
   
   private var smart:MovieClip;
   
   private var level:MovieClip;
   
   public var quality:TextField;
   
   private var operate:TextField;
   
   private var describe:TextField;
   
   private var name:TextField;
   
   private var vo:MonsterCardVo;
   
   private var txtStar:TextField;
   
   public function AttrPanel(param1:MovieClip)
   {
      super();
      mainPanel = param1;
      survival = getMc("survival");
      atk = getMc("atk");
      smart = getMc("smart");
      level = getMc("level");
      quality = this.createTextField(790,240,44,25,"left",16,16764057);
      operate = this.createTextField(790,270,44,25,"left",16,16764057);
      name = TextManager.createTextFieldBossName(488,81,154,30,"center",22,16777011,true,13382400);
      describe = TextManager.createTextMultiline(745,301,155,91,16,16764057);
      mainPanel.addChild(quality);
      mainPanel.addChild(operate);
      mainPanel.addChild(describe);
      mainPanel.addChild(name);
      txtStar = this.createTextField(17,0,23,23,"left",16,0);
      this.getMc("level").addChild(txtStar);
   }
   
   public function setData(param1:Object) : void
   {
      vo = param1 as MonsterCardVo;
      survival.gotoAndStop(vo.survival);
      atk.gotoAndStop(vo.atk);
      smart.gotoAndStop(vo.smart);
      quality.text = PropColor.getColorType(vo.quality).text;
      operate.text = vo.operate;
      describe.text = vo.describe;
      name.text = vo.name;
   }
   
   public function update() : void
   {
      var _loc1_:int = MCardManager.getIns().getBossLevel(vo.id);
      level.visible = _loc1_;
      level.gotoAndStop(_loc1_ == 0 ? 1 : _loc1_);
      txtStar.text = "";
      if(_loc1_ > 5)
      {
         level.gotoAndStop(1);
         txtStar.text = "x" + _loc1_;
      }
   }
}
