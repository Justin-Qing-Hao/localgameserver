package viewers.container.uis
{
   import com.greensock.TweenMax;
   import com.wdcgame.display.components.BuffEffectEntity;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.wui.components.Component;
   import com.ywxgame.models.manager.PwcManager;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.text.TextField;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import models.vo.module.PetBadgeVo;
   import models.vo.wing.WingSkillVo;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import viewers.component.IconBase;
   
   public class PetInfoViewer extends Component
   {
      
      private var _mcHp:MovieClip;
      
      private var _mcFp:MovieClip;
      
      private var _mcExp:MovieClip;
      
      private var _mcXp:MovieClip;
      
      private var _mc:MovieClip;
      
      private var _type:String;
      
      private var _petMc:MovieClip;
      
      private var _userVo:UserVO;
      
      private var _buffs:Vector.<BuffEffectEntity> = new Vector.<BuffEffectEntity>();
      
      private var _grayed:Boolean;
      
      private var currPetBadgeId:Number = -1;
      
      private var picon:Sprite;
      
      private var isHeti:Object;
      
      private var _currWingCdPer:Number = 0;
      
      private var _lasLv:int = -1;
      
      private var _lasHp:Number;
      
      private var _lasMp:Number;
      
      private var _lasExp:int = -1;
      
      public function PetInfoViewer(param1:DisplayObject, param2:Number, param3:Number, param4:MovieClip)
      {
         this._mc = param4;
         this.addChild(param4);
         super(param1,param2,param3);
      }
      
      public function get userVo() : UserVOBase
      {
         return _userVo;
      }
      
      public function get ps() : int
      {
         return _userVo.ps;
      }
      
      public function getBtnRevive() : DisplayObject
      {
         return _mc.btn_revive.btn_revive;
      }
      
      override protected function init() : void
      {
         var _self:*;
         change();
         super.init();
         if(_mc.mc_wingSkill)
         {
            _mc.mc_wingSkill.visible = false;
            _mc.mc_wingSkill.mc_mask.scaleY = 0;
            _mc.mc_wingSkill.mc_full.visible = _mc.mc_wingSkill.mc_release.visible = false;
            _mc.mc_wingSkill.mc_full.mouseEnabled = false;
            _mc.mc_wingSkill.mc_release.mouseEnabled = false;
            _self = this;
            _mc.mc_wingSkill.mc_mouse.addEventListener("mouseOver",function(param1:*):void
            {
               var _loc4_:WingSkillVo = null;
               var _loc2_:int = 931 + (_self.userVo.ps - 1);
               var _loc3_:Object = _self.userVo.getWingSkill();
               if(_loc3_)
               {
                  _loc4_ = Unify.vo(_loc3_.skillId,"WingSkill");
                  TipsManager.getIns().showSimple(Unify.tip(_loc2_,[_loc4_.name,_loc4_.describe]),_mc.mc_wingSkill.mc_mouse);
               }
            });
         }
      }
      
      public function change() : void
      {
         _mcHp = _mc.mcHp;
         _mcFp = _mc.mcFp;
         _mcExp = _mc.mcExp;
         _mcXp = _mc.mcXp;
         reMask(_mcHp);
         reMask(_mcFp);
         reMask(_mcExp);
         reMask(_mcXp);
         var _loc1_:TextField = _mc.txt_lev;
         if(_loc1_)
         {
            _loc1_.autoSize = "center";
         }
      }
      
      private function reMask(param1:MovieClip) : void
      {
         param1.mcBar.mask = param1.mcMask;
         if(param1.mcBar2 && param1.mcMask2)
         {
            param1.mcBar2.mask = param1.mcMask2;
         }
      }
      
      public function update(param1:UserVO) : void
      {
         var tk:TakeSkillParam;
         var vo:PetBadgeVo;
         var url:String;
         var ss:PetInfoViewer;
         var per:Number;
         var uvo:UserVO = param1;
         if(uvo.playerUserVo && uvo.playerUserVo.isNotJoinBattle)
         {
            if(this._grayed)
            {
               return;
            }
            this._grayed = true;
            this.filters = [Filter.grayFilter];
            return;
         }
         if(this._grayed)
         {
            this._grayed = false;
            this.filters = null;
         }
         if(this._lasLv != uvo.level)
         {
            this._lasLv = uvo.level;
            _mc.txt_lev.text = uvo.level + "";
         }
         if(this._lasHp != uvo.hp)
         {
            this._lasHp = uvo.hp;
            _mc.txt_hp.text = Math.round(uvo.hp) + "/" + uvo.allhpMax;
            updatePer(_mcHp,uvo.hp / uvo.allhpMax);
         }
         _mc.txt_fp.text = uvo.endurance + "/" + uvo.enduranceMax;
         updatePer(_mcFp,uvo.endurance / uvo.enduranceMax);
         if(this._lasExp != uvo.exp)
         {
         }
         this._lasExp = uvo.exp;
         _mc.txt_exp.text = uvo.exp + "/" + uvo.getNextLevelExp();
         updatePer(_mcExp,uvo.exp / uvo.getNextLevelExp());
         _mc.txt_xp.text = uvo.xp + "/" + uvo.xpMax;
         updatePer(this._mcXp,uvo.xp / uvo.xpMax);
         tk = this.userVo.takeSkills["skillXp"];
         if(!tk)
         {
            this._mcXp.visible = false;
            this._mc.txt_xp.visible = false;
         }
         else
         {
            this._mcXp.visible = true;
            this._mc.txt_xp.visible = true;
         }
         if(this.currPetBadgeId != PetUserVO(this.userVo).petBadge)
         {
            this.currPetBadgeId = Number(PetUserVO(this.userVo).petBadge);
            if(this.picon)
            {
               this.removeChild(this.picon);
               this.picon = null;
            }
            if(this.currPetBadgeId > 0 && !this.isHeti)
            {
               vo = Unify.vo(this.currPetBadgeId,"PetBadge");
               url = AssetsURL.getIconUrl(vo.icon);
               ss = this;
               this.picon = new Sprite();
               this.picon.addChild(new IconBase(url,function():void
               {
               },null,false));
               this.addChild(picon);
               this.picon.addEventListener("mouseOver",function(param1:*):void
               {
                  var _loc2_:Sprite = PwcManager.getIns().getPetBadgeTips(false);
                  TipsManager.getIns().showSimpleCustom(_loc2_,ss.picon);
               });
               picon.x = 146;
               picon.y = 34;
               if(ps == 2)
               {
                  picon.x = 2;
                  picon.y = 36;
               }
            }
         }
         this.createWing();
         if(_mc.mc_wingSkill && _mc.mc_wingSkill.visible)
         {
            per = Number(PetUserVO(this.userVo).playerUserVo.getWingSkill().cdPer);
            if(this._currWingCdPer != per)
            {
               _currWingCdPer = per;
               _mc.mc_wingSkill.mc_mask.scaleY = per;
               _mc.mc_wingSkill.mc_full.visible = per >= 1;
            }
         }
      }
      
      private function updatePer(param1:MovieClip, param2:Number) : void
      {
         if(param2 > 1)
         {
            param2 = 1;
         }
         param1.mcMask.scaleX = param2;
         if(param1.mcBar2)
         {
            if(param1.mcMask2)
            {
               TweenMax.to(param1.mcMask2,1,{"scaleX":param2});
            }
            else
            {
               TweenMax.to(param1.mcBar2,1,{"scaleX":param2});
            }
         }
      }
      
      public function getHeadMcPoint() : Point
      {
         return _mc.head.localToGlobal(new Point());
      }
      
      public function addBuff(param1:Object) : void
      {
         var _loc4_:ResourceVO = null;
         var _loc3_:BuffEffectEntity = null;
         var _loc2_:BuffVO = param1 as BuffVO;
         if(_loc2_ && _loc2_.receiveEntity && _loc2_.receiveEntity.userVo == this._userVo)
         {
            if(_loc2_.config.resourceId > 0)
            {
               _loc4_ = ResourceManager.getIns().getResourceByID(_loc2_.config.resourceId);
               if(_loc4_ && _loc4_.icon2)
               {
                  _loc3_ = new BuffEffectEntity(_loc2_,true);
                  _buffs.push(_loc3_);
                  addChild(_loc3_);
                  _loc3_.alpha = 0;
                  TweenMax.to(_loc3_,0.4,{"alpha":1});
                  updateBuffIcon();
               }
            }
         }
      }
      
      public function delBuff(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:BuffEffectEntity = null;
         var _loc2_:BuffVO = param1 as BuffVO;
         if(_loc2_ && _loc2_.receiveEntity && _loc2_.receiveEntity.userVo == this._userVo)
         {
            _loc4_ = 0;
            while(_loc4_ < _buffs.length)
            {
               _loc3_ = _buffs[_loc4_];
               if(_loc3_.ID == _loc2_.id)
               {
                  _loc3_.Destroy();
                  _buffs.splice(_loc4_,1);
                  updateBuffIcon();
                  break;
               }
               _loc4_++;
            }
         }
      }
      
      private function updateBuffIcon() : void
      {
         var _loc3_:int = 0;
         var _loc2_:BuffEffectEntity = null;
         var _loc4_:int = 50;
         var _loc1_:int = 70;
         if(isHeti)
         {
            _loc4_ = 76;
            _loc1_ = 82;
         }
         if(this._mcXp.visible == false)
         {
            _loc1_ -= 17;
         }
         if(ps == 2)
         {
            _loc4_ = 120;
            if(isHeti)
            {
               _loc4_ = 143;
            }
         }
         _loc3_ = 0;
         while(_loc3_ < _buffs.length)
         {
            _loc2_ = _buffs[_loc3_];
            _loc2_.x = _loc4_;
            _loc2_.y = _loc1_;
            if(ps == 2)
            {
               _loc4_ -= 32;
            }
            else
            {
               _loc4_ += 32;
            }
            _loc3_++;
         }
      }
      
      public function SetUserVo(param1:UserVO, param2:Boolean) : void
      {
         this._userVo = param1;
         this.isHeti = param2;
         update(this._userVo);
         createHead();
      }
      
      private function createHead() : void
      {
         var _loc2_:int = this._userVo.configVo.resourceId;
         if(PetUserVO(this._userVo).sex == 2)
         {
            _loc2_ = int(PetConfigVO(this._userVo.configVo).resource_female);
         }
         var _loc4_:ResourceVO = ResourceManager.getIns().getResourceByID(_loc2_);
         _loc4_ = PetUserVO(this._userVo).getResourceVo();
         var _loc3_:String = _loc4_.getIcon1Url();
         if(this.isHeti)
         {
            _loc3_ = _loc4_.getIcon2Url();
         }
         var _loc1_:IconBase = new IconBase(_loc3_);
         _mc.head.addChild(_loc1_);
      }
      
      private function createWing() : void
      {
         var _loc1_:Object = null;
         if(_mc.mc_wingSkill && GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.canTakeWingSkill)
         {
            if(PetUserVO(this.userVo).playerUserVo)
            {
               _loc1_ = PetUserVO(this.userVo).playerUserVo.getWingSkill();
            }
            _mc.mc_wingSkill.visible = _loc1_ != null;
         }
      }
      
      override public function Destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BuffEffectEntity = null;
         this._userVo = null;
         _loc2_ = 0;
         while(_loc2_ < _buffs.length)
         {
            _loc1_ = _buffs[_loc2_];
            _loc1_.Destroy();
            _loc2_++;
         }
         _buffs.length = 0;
         super.Destroy();
      }
   }
}

