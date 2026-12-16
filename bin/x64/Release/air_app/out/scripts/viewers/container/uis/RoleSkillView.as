package viewers.container.uis
{
   import com.greensock.TweenMax;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.TakeSkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.filters.Filter;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.wui.components.Component;
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import modules.utils.prop.ItemClass;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.roles.Yy;
   import prefabs.scripts.roles.bjs.JianRuoPanShi;
   import prefabs.scripts.roles.bjs.MengGong;
   import prefabs.scripts.roles.bls.LeiTing;
   import prefabs.scripts.roles.yjs.YuFeng;
   import viewers.component.IconSprite;
   import viewers.component.SkillPropTip;
   import viewers.component.SkillTip;
   import viewers.component.SkillXpTip;
   import viewers.component.ZTextField;
   
   public class RoleSkillView extends Component
   {
      
      private var _mc:MovieClip;
      
      private var _userVo:UserVO;
      
      private var _isWushuanFull:Boolean;
      
      private var _icons:Array;
      
      private var _qubg:Array;
      
      private var _cds:Array;
      
      private var _skillnexteffs:Array;
      
      private var _skillwj10effs:Array;
      
      private var _grayed:Boolean;
      
      private var currXpPer:Number = -1;
      
      public function RoleSkillView(param1:DisplayObjectContainer, param2:Number, param3:Number, param4:MovieClip)
      {
         this._mc = param4;
         this._mc.cacheAsBitmap = true;
         this._mc.mcXPA.addEventListener("mouseOver",onMcXpMouseOver);
         this._mc.keyCodeMc.mouseEnabled = false;
         if(this._mc.mc_panshi)
         {
            this._mc.mc_panshi.visible = false;
            this._mc.mc_panshi.mouseEnabled = false;
         }
         if(this._mc.mc_menggong)
         {
            this._mc.mc_menggong.visible = false;
            this._mc.mc_menggong.mouseEnabled = false;
         }
         if(this._mc.mc_yufeng)
         {
            this._mc.mc_yufeng.visible = false;
            this._mc.mc_yufeng.mouseEnabled = false;
         }
         if(this._mc.mc_leiting)
         {
            this._mc.mc_leiting.visible = false;
            this._mc.mc_leiting.mouseEnabled = false;
         }
         this.addChild(param4);
         super(param1,param2,param3);
      }
      
      protected function onMcXpMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:SkillConfigVO = null;
         var _loc3_:TakeSkillParam = this.userVo.getTakeSkillByAc("skillXp");
         if(_loc3_)
         {
            _loc2_ = UserVO(this.userVo).getSkillConfigByID(_loc3_.skid);
            SkillXpTip.ShowTip(_loc2_,this._mc.mcXPA,this.userVo as UserVO);
         }
      }
      
      public function get userVo() : UserVOBase
      {
         return _userVo;
      }
      
      public function SetUserVo(param1:UserVO) : void
      {
         this._userVo = param1;
         createSkillIcon();
         update(this._userVo);
         createPanShi();
         createMengGong();
      }
      
      private function createMengGong() : void
      {
         if(UserModelManager.isBJMengGong(this._userVo.charId))
         {
            if(this._mc.mc_menggong)
            {
               this._mc.mc_menggong.visible = true;
            }
         }
      }
      
      private function createPanShi() : void
      {
         if(UserModelManager.isBJPanShi(this._userVo.charId))
         {
            if(this._mc.mc_panshi)
            {
               this._mc.mc_panshi.visible = true;
            }
         }
      }
      
      private function createYuFeng() : void
      {
         if(UserModelManager.isYjYuFeng(this._userVo.charId))
         {
            if(this._mc.mc_yufeng)
            {
               this._mc.mc_yufeng.visible = true;
            }
         }
      }
      
      private function createLeiTing() : void
      {
         if(UserModelManager.isYjYuFeng(this._userVo.charId))
         {
            if(this._mc.mc_leiting)
            {
               this._mc.mc_leiting.visible = true;
            }
         }
      }
      
      private function updatePanShi() : void
      {
         var _loc2_:GameObject = null;
         var _loc1_:JianRuoPanShi = null;
         if(UserModelManager.isBJPanShi(this._userVo.charId))
         {
            _loc2_ = BattleModelManager.getIns().getEntityByUserVo(this._userVo);
            if(_loc2_)
            {
               _loc1_ = _loc2_.getComponent(JianRuoPanShi) as JianRuoPanShi;
               if(_loc1_)
               {
                  this._mc.mc_panshi.mc_mask.scaleX = _loc1_.getPowerPercent();
                  this._mc.mc_panshi.visible = true;
                  if(_loc1_.isPowerFull)
                  {
                     this._mc.mc_panshi.mc_full.visible = true;
                  }
                  else
                  {
                     this._mc.mc_panshi.mc_full.visible = false;
                  }
               }
               else
               {
                  this._mc.mc_panshi.visible = false;
               }
            }
         }
      }
      
      private function updateMengGong() : void
      {
         var _loc2_:GameObject = null;
         var _loc1_:MengGong = null;
         if(UserModelManager.isBJMengGong(this._userVo.charId))
         {
            _loc2_ = BattleModelManager.getIns().getEntityByUserVo(this._userVo);
            if(_loc2_)
            {
               _loc1_ = _loc2_.getComponent(MengGong) as MengGong;
               if(_loc1_)
               {
                  this._mc.mc_menggong.visible = true;
                  this._mc.mc_menggong.txt_num.text = "" + _loc1_.currentCount;
               }
               else
               {
                  this._mc.mc_menggong.visible = false;
               }
            }
         }
      }
      
      private function updateYuFeng() : void
      {
         var _loc2_:GameObject = null;
         var _loc1_:YuFeng = null;
         if(UserModelManager.isYjYuFeng(this._userVo.charId))
         {
            _loc2_ = BattleModelManager.getIns().getEntityByUserVo(this._userVo);
            if(_loc2_)
            {
               _loc1_ = _loc2_.getComponent(YuFeng) as YuFeng;
               if(_loc1_)
               {
                  this._mc.mc_yufeng.visible = true;
                  this._mc.mc_yufeng.mc_mask.scaleX = _loc1_.getPowerPercent();
                  if(_loc1_.isPowerFull)
                  {
                     this._mc.mc_yufeng.mc_full.visible = true;
                  }
                  else
                  {
                     this._mc.mc_yufeng.mc_full.visible = false;
                  }
               }
               else
               {
                  this._mc.mc_yufeng.visible = false;
               }
            }
         }
      }
      
      private function updateLeiTing() : void
      {
         var _loc2_:GameObject = null;
         var _loc1_:LeiTing = null;
         if(!this._mc.mc_leiting)
         {
            return;
         }
         if(UserModelManager.isLeiTing(this._userVo.charId))
         {
            _loc2_ = BattleModelManager.getIns().getEntityByUserVo(this._userVo);
            if(_loc2_)
            {
               _loc1_ = _loc2_.getComponent(LeiTing) as LeiTing;
               if(_loc1_)
               {
                  this._mc.mc_leiting.visible = true;
                  this._mc.mc_leiting.mc_mask.scaleX = _loc1_.getPowerPercent();
                  if(_loc1_.isPowerFull)
                  {
                     this._mc.mc_leiting.mc_full.visible = true;
                  }
                  else
                  {
                     this._mc.mc_leiting.mc_full.visible = false;
                  }
               }
               else
               {
                  this._mc.mc_leiting.visible = false;
               }
            }
         }
      }
      
      private function updateYy() : void
      {
         var _loc3_:Class = null;
         var _loc1_:MovieClip = null;
         var _loc2_:Yy = null;
         var _loc4_:GameObject = null;
         if(UserModelManager.isYy(this._userVo.charId))
         {
            if(!this._mc.mc_yy)
            {
               try
               {
                  _loc3_ = AssetManager.getIns().getClass("mission","mc_yy_p" + this.userVo.ps);
                  _loc1_ = new _loc3_() as MovieClip;
                  this._mc.mc_yy = _loc1_;
                  _loc1_.x = this.userVo.ps == 1 ? 60 : 70;
                  _loc1_.y = -19;
                  this._mc.addChild(this._mc.mc_yy);
                  this._mc.mc_yy.mc_mask.scaleX = 0;
                  this._mc.mc_yy.mc_full.visible = false;
                  this._mc.mc_yy.mc_phase_max.gotoAndStop(1);
               }
               catch(error:Error)
               {
                  this._mc.mc_yy = this._mc.mc_leiting;
                  this._mc.mc_yy.visible = true;
               }
            }
            if(!this._mc.mc_yy.char)
            {
               _loc4_ = BattleModelManager.getIns().getEntityByUserVo(this._userVo);
               if(_loc4_)
               {
                  _loc2_ = _loc4_.getComponent(Yy) as Yy;
                  this._mc.mc_yy.char = _loc2_;
                  this._mc.mc_yy.char;
                  if(!_loc2_)
                  {
                     this._mc.mc_yy.visible = false;
                  }
               }
            }
            if(!this._mc.mc_yy.char)
            {
               return;
            }
            _loc2_ = this._mc.mc_yy.char;
            if(this._mc.mc_yy.powerMax1 != _loc2_.poweMax1)
            {
               this._mc.mc_yy.mc_kd1_min.visible = _loc2_.poweMax1;
               this._mc.mc_yy.mc_kd2_min.visible = _loc2_.poweMax1;
               this._mc.mc_yy.mc_phase_min.visible = _loc2_.poweMax1;
               this._mc.mc_yy.powerMax1 = _loc2_.poweMax1;
            }
            if(this._mc.mc_yy.powerMax2 != _loc2_.poweMax2)
            {
               this._mc.mc_yy.mc_kd1_max.visible = _loc2_.poweMax2;
               this._mc.mc_yy.mc_kd2_max.visible = _loc2_.poweMax2;
               this._mc.mc_yy.mc_phase_max.visible = _loc2_.poweMax2;
               this._mc.mc_yy.powerMax2 = _loc2_.poweMax2;
            }
            if(this._mc.mc_yy.mc_phase_min.currentFrame != _loc2_.getPhase())
            {
               this._mc.mc_yy.mc_phase_min.gotoAndStop(_loc2_.getPhase());
            }
            if(this._mc.mc_yy.mc_phase_max.currentFrame != _loc2_.getPhase())
            {
               this._mc.mc_yy.mc_phase_max.gotoAndStop(_loc2_.getPhase());
            }
            this._mc.mc_yy.visible = _loc2_.canAddPower();
            this._mc.mc_yy.mc_mask.scaleX = _loc2_.getPowerPercent();
            this._mc.mc_yy.mc_full.visible = _loc2_.isPowerFull;
         }
      }
      
      public function onSkillChange(param1:UserVO) : void
      {
         clear();
         createSkillIcon();
         update(this._userVo);
      }
      
      public function transforming(param1:UserVO) : void
      {
         clear();
         createSkillIcon();
         update(this._userVo);
         this.updateSkillMP();
      }
      
      private function clear() : void
      {
         for each(var _loc4_:IconSprite in _icons)
         {
            _loc4_.removeEventListener("mouseMove",this.onMouseOver);
            _loc4_.Destroy();
         }
         for each(var _loc3_:MovieClip in _cds)
         {
            if(_loc3_ && _loc3_.parent && _loc3_.parent.contains(_loc3_))
            {
               _loc3_.parent.removeChild(_loc3_);
            }
         }
         for each(var _loc1_:Bitmap in _qubg)
         {
            if(_loc1_.parent && _loc1_.parent.contains(_loc1_))
            {
               _loc1_.parent.removeChild(_loc1_);
            }
         }
         for each(var _loc2_:MovieClip in _skillnexteffs)
         {
            if(_loc2_ && _loc2_.parent && _loc2_.parent.contains(_loc2_))
            {
               _loc2_.parent.removeChild(_loc2_);
            }
         }
         for each(_loc2_ in _skillwj10effs)
         {
            if(_loc2_ && _loc2_.parent && _loc2_.parent.contains(_loc2_))
            {
               _loc2_.parent.removeChild(_loc2_);
            }
         }
         this.currXpPer = -1;
         _icons = null;
         _cds = null;
         _qubg = null;
         _skillnexteffs = null;
         _skillwj10effs = null;
      }
      
      private function createSkillIcon() : void
      {
         var _loc6_:String = null;
         var _loc1_:IconSprite = null;
         var _loc14_:MovieClip = null;
         var _loc3_:TakeSkillParam = null;
         var _loc8_:int = 0;
         var _loc7_:ResourceVO = null;
         var _loc5_:int = 0;
         var _loc2_:Object = null;
         var _loc15_:Bitmap = null;
         var _loc11_:int = 0;
         var _loc12_:ZTextField = null;
         var _loc9_:Class = AssetManager.getIns().getClass("mission","cdTime");
         var _loc13_:Class = AssetManager.getIns().getClass("mission","skillnexteff");
         var _loc4_:uint = 7;
         _icons = new Array(_loc4_);
         _cds = new Array(_loc4_);
         _skillnexteffs = new Array(5);
         _skillwj10effs = new Array(5);
         _qubg = new Array(_loc4_);
         var _loc10_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < 5)
         {
            _loc3_ = this._userVo.takeSkills["skill" + (_loc8_ + 1)];
            _loc10_.push(_loc3_);
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc10_.length)
         {
            _loc3_ = _loc10_[_loc8_];
            if(_loc3_)
            {
               if(_loc3_.isSkill())
               {
                  _loc7_ = ModelManager.getSkillResourceUrlBySkillId(_loc3_.skid);
                  if(_loc7_)
                  {
                     _loc6_ = ModelManager.getSkillResourceUrlBySkillId(_loc3_.skid).getIcon3Url();
                  }
                  else
                  {
                     _loc6_ = null;
                  }
                  _loc1_ = new IconSprite(_loc6_,null,AssetsURL.getIconUrl("skill/min/wenhao.png"));
                  _loc1_.data = _loc3_;
                  this._mc.mc_icon.addChild(_loc1_);
                  _loc1_.x = _loc8_ * 41;
                  _icons[_loc8_] = _loc1_;
                  _loc14_ = new _loc9_();
                  _loc14_.stop();
                  _loc14_.gotoAndStop(_loc14_.totalFrames);
                  _loc14_.mouseEnabled = false;
                  this._mc.mc_icon.addChild(_loc14_);
                  _loc14_.x = _loc8_ * 41;
                  _cds[_loc8_] = _loc14_;
                  _loc1_.addEventListener("mouseOver",onMouseOver);
                  _loc14_ = new _loc13_();
                  _loc14_.stop();
                  _loc14_.gotoAndStop(1);
                  _loc14_.mouseEnabled = false;
                  _loc14_.visible = false;
                  this._mc.mc_icon.addChild(_loc14_);
                  _loc14_.x = _loc8_ * 41;
                  _skillnexteffs[_loc8_] = _loc14_;
               }
            }
            _loc8_++;
         }
         _loc5_ = 0;
         while(_loc5_ < 2)
         {
            _loc3_ = this._userVo.takeSkills["Item" + (_loc5_ + 1)];
            if(_loc3_ && _loc3_.isItem())
            {
               _loc2_ = ItemVoManager.getIns().getConfigVoById(_loc3_.itemId);
               _loc15_ = ModelManager.getPropSkillQualBg(_loc2_.quality);
               this._mc.mc_icon2.addChild(_loc15_);
               _loc15_.x = -_loc15_.width / 2;
               _loc15_.y -= _loc15_.height / 2;
               _loc15_.y += 39 * _loc5_;
               _qubg[5 + _loc5_] = _loc15_;
               _loc6_ = ModelManager.getSkillResourceUrlByItemId(_loc3_.itemId).getIcon3Url();
               _loc1_ = new IconSprite(_loc6_);
               _loc1_.data = _loc3_;
               this._mc.mc_icon2.addChild(_loc1_);
               _loc1_.x = 0;
               _loc1_.y = _loc5_ * 39;
               _icons[5 + _loc5_] = _loc1_;
               _loc14_ = new _loc9_();
               _loc14_.stop();
               _loc14_.gotoAndStop(_loc14_.totalFrames);
               _loc14_.mouseEnabled = false;
               this._mc.mc_icon2.addChild(_loc14_);
               _loc14_.x = 0;
               _loc14_.y = _loc5_ * 39;
               _cds[_loc5_ + 5] = _loc14_;
               _loc11_ = 0;
               _loc12_ = new ZTextField(_loc11_.toString(),_loc1_,12,16777215);
               _loc12_.filters = [new GlowFilter(0,1,2,2,4)];
               _loc12_.name = "itemNum";
               _loc12_.x = -18;
               _loc12_.y = -18;
               _loc1_.addEventListener("mouseOver",onMouseOver);
            }
            _loc5_++;
         }
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc4_:Number = NaN;
         var _loc2_:IconSprite = param1.currentTarget as IconSprite;
         var _loc5_:TakeSkillParam = _loc2_.data as TakeSkillParam;
         if(_loc5_.isSkill())
         {
            _loc3_ = UserVO(this.userVo).getSkillConfigByID(_loc5_.skid);
            if(this.userVo.isQc || this.userVo.isPvP)
            {
               SkillTip.ShowTip(_loc3_,_loc2_,_loc3_.pkCD,this.userVo as UserVO);
            }
            else if(this.userVo.isFightWorldBoss)
            {
               SkillTip.ShowTip(_loc3_,_loc2_,_loc3_.worldBossCD,this.userVo as UserVO);
            }
            else
            {
               SkillTip.ShowTip(_loc3_,_loc2_,_loc3_.cd);
            }
         }
         else
         {
            _loc4_ = _loc5_.itemId;
            SkillPropTip.ShowTip(_loc4_,_loc2_);
         }
      }
      
      public function update(param1:UserVO) : void
      {
         var _loc4_:Boolean = false;
         var _loc2_:GameObject = null;
         var _loc3_:ManEntity = null;
         if(param1.isNotJoinBattle)
         {
            if(this._grayed)
            {
               return;
            }
            this._grayed = true;
            this._mc.filters = [Filter.grayFilter];
            this.filters = [Filter.grayFilter];
         }
         else if(this._grayed)
         {
            this._grayed = false;
            this.filters = null;
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isShou())
         {
            if(this._grayed)
            {
               return;
            }
            this._grayed = true;
            this.filters = [Filter.grayFilter];
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.closeRoleSkill)
         {
            if(this._grayed)
            {
               return;
            }
            this._grayed = true;
            this.filters = [Filter.grayFilter];
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isHalo() || 1)
         {
            _loc4_ = false;
            _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(param1);
            if(_loc2_)
            {
               _loc3_ = _loc2_.getComponent(ManEntity) as ManEntity;
               if(_loc3_ && !_loc3_.CanSkill)
               {
                  _loc4_ = true;
               }
            }
            if(_loc4_)
            {
               this.filters = [Filter.grayFilter];
            }
            else
            {
               this.filters = null;
            }
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.closeRoleAllSkill)
         {
            if(this._grayed && !this.filters)
            {
               this.filters = [Filter.grayFilter];
               return;
            }
            this._grayed = true;
            this.filters = [Filter.grayFilter];
         }
         updateXPPer(this._mc.mcXP,param1.xp / param1.xpMax);
         updateSkillMP();
         updatePanShi();
         updateMengGong();
         updateYuFeng();
         updateLeiTing();
         updateYy();
      }
      
      private function updateSkillMP() : void
      {
         var _loc9_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:SkillConfigVO = null;
         var _loc10_:int = 0;
         var _loc6_:ManEntity = null;
         var _loc8_:int = 0;
         var _loc14_:Array = null;
         var _loc15_:Array = null;
         var _loc4_:TakeSkillParam = null;
         var _loc7_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc5_:* = undefined;
         var _loc11_:ZTextField = null;
         var _loc1_:int = 0;
         var _loc2_:GameObject = GameFrame.battleModelManager.getEntityByUserVo(this.userVo);
         if(_loc2_)
         {
            _loc6_ = _loc2_.getComponent(ManEntity) as ManEntity;
         }
         _loc8_ = 0;
         loop0:
         for(; _loc8_ < _icons.length; _loc8_++)
         {
            if(_icons[_loc8_])
            {
               _loc14_ = [];
               _loc15_ = [];
               while(true)
               {
                  _loc4_ = _icons[_loc8_].data;
                  if(_loc4_.isSkill())
                  {
                     _loc13_ = this._userVo.getSkillConfigByID(_loc4_.skid);
                     if(!_loc13_)
                     {
                        throw new NullError("skid=" + _loc4_.skid + "_charid=" + this._userVo.charId);
                     }
                     _loc9_ = ModelManager.getMpBySkillConfig(_loc13_);
                     _loc12_ = ModelManager.getHpBySkillConfig(_loc13_);
                     _loc7_ = _loc9_ >= this._userVo.mp;
                     if(_loc2_)
                     {
                        if(_loc6_)
                        {
                           _loc7_ = _loc6_.GetMpEnough(_loc13_);
                        }
                     }
                     if(!_loc7_)
                     {
                        _loc14_ = [Filter.grayFilter];
                     }
                     _loc7_ = _loc12_ >= this._userVo.hp;
                     if(_loc2_ && _loc6_)
                     {
                        _loc7_ = _loc6_.GetHpEnough(_loc13_);
                        if(_loc13_.id == 1101590 || _loc13_.id == 1101290)
                        {
                           _loc7_ = _loc6_.userVo.hp / _loc6_.userVo.allhpMax > 0.15;
                        }
                     }
                     if(!_loc7_)
                     {
                        _loc14_ = [Filter.grayFilter];
                     }
                     if(_loc13_.getHasClosed(BattleModelManager.getIns().levelInfo.Config.closeSkills))
                     {
                        _loc14_ = [Filter.grayFilter];
                     }
                     if((this.userVo.type == "role" || this.userVo.type == "horse") && BattleModelManager.getIns().levelInfo.getLockKey(_loc4_.acname))
                     {
                        _loc14_ = [Filter.grayFilter];
                     }
                     if(_loc13_.enabled == false)
                     {
                        _loc14_ = [Filter.grayFilter];
                     }
                     _loc10_ = _loc13_.cdper * 100;
                     if(this.userVo.isPvP || this.userVo.isQc)
                     {
                        _loc10_ = _loc13_.getpkCDPer() * 100;
                     }
                     else if(this.userVo.isFightWorldBoss)
                     {
                        _loc10_ = _loc13_.getworldBossCDPer() * 100;
                     }
                     _loc4_.curCd = 1 - _loc10_ / 100;
                     if(_loc10_ < 100)
                     {
                     }
                     if(_cds[_loc8_].currentFrame != _loc10_ + 1)
                     {
                        _cds[_loc8_].gotoAndStop(_loc10_ + 1);
                     }
                     if(_loc13_.showInUsing && _loc13_.inUsing)
                     {
                        _skillnexteffs[_loc8_].play();
                        _skillnexteffs[_loc8_].visible = true;
                     }
                     else if(_skillnexteffs[_loc8_].currentFrame != 1)
                     {
                        _skillnexteffs[_loc8_].gotoAndStop(1);
                        _skillnexteffs[_loc8_].visible = false;
                     }
                     if(_loc13_.canUseInGround == false)
                     {
                        if(_loc6_ && _loc6_.onGround)
                        {
                           _loc14_ = [Filter.grayFilter];
                        }
                     }
                     break;
                  }
                  if(!_loc4_.isItem())
                  {
                     break;
                  }
                  _loc3_ = false;
                  _loc5_ = ItemVoManager.getIns().getConfigVoById(_loc4_.itemId);
                  if(_loc5_ && _loc5_.propType == 2100)
                  {
                     _loc3_ = true;
                  }
                  if(!_loc3_)
                  {
                     if(GameFrame.battleModelManager.levelInfo.isMultiplayer)
                     {
                        _loc14_ = [Filter.grayFilter];
                        _loc15_ = [Filter.grayFilter];
                        if(GameFrame.battleModelManager.levelInfo.Config.isQc())
                        {
                           _loc14_ = [Filter.grayFilter];
                           _loc15_ = [Filter.grayFilter];
                        }
                        else if(GameFrame.battleModelManager.levelInfo.Config.isPvP())
                        {
                           _loc14_ = [Filter.grayFilter];
                           _loc15_ = [Filter.grayFilter];
                        }
                     }
                     if(GameFrame.battleModelManager.levelInfo.Config.isPk() || GameFrame.battleModelManager.levelInfo.Config.isUnionBoss() || GameFrame.battleModelManager.levelInfo.Config.isWorldBoss() || GameFrame.battleModelManager.levelInfo.Config.isShou() || GameFrame.battleModelManager.levelInfo.Config.islh() || ModelManager.getCanUseItem() == false)
                     {
                        _loc14_ = [Filter.grayFilter];
                        _loc15_ = [Filter.grayFilter];
                     }
                  }
                  if(ModelManager.checkItemCanUseInLevel(_loc4_.itemId) == false)
                  {
                     _loc14_ = [Filter.grayFilter];
                     _loc15_ = [Filter.grayFilter];
                  }
                  _loc13_ = this._userVo.getSkillConfigByPropID(_loc4_.itemId);
                  _loc10_ = _loc13_.getCDPer() * 100;
                  if(this.userVo.isPvP || this.userVo.isQc)
                  {
                     _loc10_ = _loc13_.getpkCDPer() * 100;
                  }
                  else if(this.userVo.isFightWorldBoss)
                  {
                     _loc10_ = _loc13_.getworldBossCDPer() * 100;
                  }
                  _loc4_.curCd = 1 - _loc10_ / 100;
                  if(_loc10_ >= 100)
                  {
                     _loc10_;
                  }
                  if(_cds[_loc8_].currentFrame != _loc10_ + 1)
                  {
                     _cds[_loc8_].gotoAndStop(_loc10_ + 1);
                  }
                  _loc11_ = Sprite(_icons[_loc8_]).getChildByName("itemNum") as ZTextField;
                  if(!ItemClass.isCardYw(_loc4_.itemId))
                  {
                     _loc1_ = UserModelManager.getIns().getUseItemNum(_loc4_.itemId);
                     if(_loc1_ < 1)
                     {
                        _loc14_ = [Filter.grayFilter];
                        _loc15_ = [Filter.grayFilter];
                     }
                     if(_loc11_)
                     {
                        _loc11_.text = _loc1_.toString();
                        if(_loc1_ == 2147483647)
                        {
                           _loc11_.text = "";
                        }
                     }
                     break;
                  }
                  if(_loc11_)
                  {
                     _loc11_.text = "";
                  }
                  if(GameFrame.battleModelManager.levelInfo.Config.canTakeMonsterCard == false || GameFrame.battleModelManager.levelInfo.isMultiplayer)
                  {
                     _loc14_ = [Filter.grayFilter];
                     _loc15_ = [Filter.grayFilter];
                  }
                  if(_icons[_loc8_].filters.length != _loc14_.length)
                  {
                     _icons[_loc8_].filters = _loc14_;
                  }
                  if(_qubg[_loc8_] && _qubg[_loc8_].filters.length != _loc15_.length)
                  {
                     _qubg[_loc8_].filters = _loc15_;
                  }
                  continue loop0;
               }
               if(_icons[_loc8_].filters.length != _loc14_.length)
               {
                  _icons[_loc8_].filters = _loc14_;
               }
               if(_qubg[_loc8_] && _qubg[_loc8_].filters.length != _loc15_.length)
               {
                  _qubg[_loc8_].filters = _loc15_;
               }
            }
         }
      }
      
      private function getMp(param1:Array, param2:int) : int
      {
         param2 -= 1;
         if(param2 >= param1.length)
         {
            param2 = param1.length - 1;
         }
         return int(param1[param2]);
      }
      
      private function updateXPPer(param1:MovieClip, param2:Number) : void
      {
         if(isNaN(param2))
         {
            param2 = 0;
         }
         if(this.currXpPer == param2)
         {
            return;
         }
         this.currXpPer = param2;
         if(param2 > 1)
         {
            param2 = 1;
         }
         TweenMax.to(param1.mcMask,1,{"scaleX":param2});
         if(param2 >= 1 && _isWushuanFull == false)
         {
            _isWushuanFull = true;
            this._mc.mcXPA.gotoAndPlay(2);
            if(GameFrame.battleModelManager.levelInfo.Config.id > 3)
            {
               this._mc.mcXPA.mcspace.visible = false;
            }
         }
         else if(param2 < 1)
         {
            _isWushuanFull = false;
            this._mc.mcXPA.gotoAndStop(1);
         }
      }
      
      override public function Destroy() : void
      {
         if(_mc)
         {
            this._mc.mcXPA.removeEventListener("mouseOver",onMcXpMouseOver);
            _mc.stop();
            if(_mc.mc_yy)
            {
               _mc.mc_yy.char = null;
            }
            _mc.removeChildren();
         }
         clear();
         this._userVo = null;
         _mc = null;
         super.Destroy();
      }
   }
}

