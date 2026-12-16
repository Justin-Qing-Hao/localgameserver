package viewers.container.layers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.GameObjectPool;
   import com.wdcgame.engine.model.IObjectPool;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.net.vo.AssetVO;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.NumberManager;
   import models.managers.TowerModelManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import modules.ModulesBase;
   import org.moon.TextManager;
   import viewers.component.BaoDuBleedNumber;
   import viewers.component.BleedNumber;
   import viewers.component.BossBleed;
   import viewers.component.BossComing;
   import viewers.component.HitCombox;
   import viewers.component.IconBase;
   import viewers.component.MiaoSaNumber;
   import viewers.component.MpNumber;
   import viewers.component.NewAddHpNumber;
   import viewers.component.PowerIcon;
   import viewers.component.SkillComing;
   
   public class BattleTopLayer extends ModulesBase
   {
      
      private static const RECT:Rectangle = new Rectangle(0,0,940,590);
      
      private var _hitCombox:HitCombox;
      
      private var _catchPetTip:Bitmap;
      
      private var locates:Array = [];
      
      private var _skillcoming:SkillComing;
      
      private var _bossBleeds:Vector.<BossBleed> = new Vector.<BossBleed>();
      
      private var towerLevelMc:MovieClip;
      
      private var _meCampId:int;
      
      private var _hitComboxs:Object = {};
      
      private var _hurts:Array = [];
      
      private var _hurtReals:Array = [];
      
      private var _showAttInfoDelay:Boolean;
      
      public function BattleTopLayer(param1:Vector.<AssetVO>, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0)
      {
         super(param1,param2,param3,param4);
      }
      
      public function get hitCombox() : HitCombox
      {
         _hitCombox = _hitComboxs[GameData.uid];
         return _hitCombox;
      }
      
      override protected function drawUI() : void
      {
         var _loc9_:Vector.<UserVOBase> = undefined;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:UserVO = null;
         var _loc5_:Class = null;
         var _loc3_:MovieClip = null;
         var _loc11_:ResourceVO = null;
         var _loc10_:String = null;
         var _loc1_:IconBase = null;
         _loc5_ = null;
         _loc6_ = null;
         super.drawUI();
         var _loc4_:IObjectPool = GameObjectPool.getIns().hasGameObject("bossComing");
         if(!_loc4_)
         {
            GameObjectPool.getIns().addGameObject(new BossComing(this,0,0),"bossComing");
            _loc4_ = GameObjectPool.getIns().hasGameObject("bossComing");
            if(_loc4_)
            {
               _loc4_.SetActive(false);
               _loc4_.SetParent(this);
            }
         }
         else
         {
            _loc4_.SetParent(this);
         }
         ManResourceManager.getIns().BuildManResourceVOByLoad(_ass.url,_ass.data,11,onReday);
         if(GameFrame.battleModelManager.levelInfo && (GameFrame.battleModelManager.levelInfo.Config.isPvP() || GameFrame.battleModelManager.levelInfo.Config.isPvP2() || GameFrame.battleModelManager.levelInfo.Config.isQc() || GameFrame.battleModelManager.levelInfo.Config.isXzQc() || GameFrame.battleModelManager.levelInfo.Config.isQc2()))
         {
            _loc9_ = GameFrame.battleModelManager.levelInfo.users;
            _loc7_ = int(_loc9_.length);
            _loc8_ = 200 + (BattleTopLayer.RECT.height - 200) / 2 - (_loc7_ - 1) * 90 / 2;
            _loc2_ = 0;
            while(_loc2_ < _loc7_)
            {
               _loc6_ = UserVO(_loc9_[_loc2_]);
               if(_loc6_)
               {
                  if(_loc6_.isMe == false)
                  {
                     _loc5_ = AssetManager.getIns().getClass("qc","locateOtherPlayer");
                     if((GameFrame.battleModelManager.levelInfo.Config.isPvP2() || GameFrame.battleModelManager.levelInfo.Config.isQc2()) && _loc6_.isEnemy == false)
                     {
                        _loc5_ = AssetManager.getIns().getClass("qc","locateMePlayer");
                     }
                     _loc3_ = new _loc5_();
                     _loc11_ = ResourceManager.getIns().getResourceByID(_loc6_.configVo.resourceId);
                     _loc10_ = _loc11_.getIcon1Url();
                     _loc1_ = new IconBase(_loc10_);
                     _loc3_.head.addChild(_loc1_);
                     this.addChild(_loc3_);
                     _loc3_.visible = false;
                     _loc3_.y = _loc8_;
                     _loc8_ += 90;
                     this.locates.push({
                        "mc":_loc3_,
                        "uvo":_loc6_
                     });
                  }
                  else
                  {
                     this._meCampId = _loc6_.campId;
                  }
               }
               _loc2_++;
            }
         }
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0)
         {
            _loc5_ = AssetManager.getIns().getClass("mission","towerLevel");
            this.towerLevelMc = new _loc5_();
            this.addChild(this.towerLevelMc);
            _loc6_ = UserVO(GameFrame.battleModelManager.levelInfo.users[0]);
            this.towerLevelMc.x = 75;
            this.towerLevelMc.y = 130;
            this.towerLevelMc.txt_lev.text = (TowerModelManager.getIns().tLevel - 1) * 10 + TowerModelManager.getIns().currInd;
            this.createTextField(this.towerLevelMc.txt_name,TowerModelManager.getIns().getTowerMode());
         }
         this._showAttInfoDelay = true;
         if(this._showAttInfoDelay)
         {
            this.addEventListener("enterFrame",this.onEnterFrame);
         }
      }
      
      protected function onEnterFrame(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(this._hurts.length > 0)
         {
            _loc2_ = int(this._hurts.length);
            if(_loc2_ > 30)
            {
               _loc3_ = 8;
               while(_loc3_ > 0)
               {
                  _loc3_--;
                  this.showHurt(this._hurts.shift(),false);
               }
            }
            else
            {
               this.showHurt(this._hurts.shift(),false);
            }
         }
         if(this._hurtReals.length > 0)
         {
            this.showHurtReal(this._hurtReals.shift(),false);
         }
      }
      
      private function createTextField(param1:TextField, param2:*) : TextField
      {
         if(!param1)
         {
            return null;
         }
         var _loc4_:TextFormat = param1.defaultTextFormat;
         var _loc3_:TextField = new TextField();
         _loc3_.selectable = false;
         _loc3_.mouseEnabled = false;
         _loc3_.autoSize = param1.autoSize;
         _loc3_.x = param1.x;
         _loc3_.y = param1.y;
         _loc3_.width = param1.width;
         var _loc5_:TextFormat = new TextFormat();
         _loc3_.embedFonts = true;
         _loc5_.font = TextManager.fonts[TextManager.fontName];
         _loc5_.size = _loc4_.size;
         _loc5_.align = _loc4_.align;
         _loc5_.color = _loc4_.color;
         _loc3_.defaultTextFormat = _loc5_;
         _loc3_.filters = param1.filters;
         _loc3_.text = param2;
         param1.parent.addChild(_loc3_);
         param1.parent.removeChild(param1);
         return _loc3_;
      }
      
      private function onReday(param1:ManResourceVO) : void
      {
      }
      
      public function showHurt(param1:AttackInfoVO, param2:Boolean = true) : void
      {
         var _loc3_:* = undefined;
         if(UserVO(param1.hurtUser))
         {
            if(param1.hurtUser.isRobot && UserVO(param1.hurtUser).isUnionBossFriend)
            {
               if(BleedNumber.Count > 10)
               {
                  return;
               }
            }
         }
         if(UserVO(param1.attUser))
         {
            if(param1.attUser.isRobot && UserVO(param1.attUser).isUnionBossFriend)
            {
               if(BleedNumber.Count > 10)
               {
                  return;
               }
            }
         }
         if(param1.damageValue == 0)
         {
            return;
         }
         if(param2 && this._showAttInfoDelay)
         {
            _hurts.push(param1);
            return;
         }
         if(param1.damageType == 0)
         {
            if(param1.isBao)
            {
               _loc3_ = new BaoDuBleedNumber(param1.damageValue);
            }
            else if(param1.hurtUser.isMe == false)
            {
               if(!param1.damage_double)
               {
                  _loc3_ = NumberManager.getIns().getNumber();
               }
               else
               {
                  _loc3_ = NumberManager.getIns().getNumber2();
               }
               _loc3_.setNum(param1.damageValue);
            }
            else if(param1.hurtUser.isMe)
            {
               if(!param1.damage_double)
               {
                  _loc3_ = NumberManager.getIns().getPlayerBleed();
               }
               else
               {
                  _loc3_ = NumberManager.getIns().getNumber2();
               }
               _loc3_.setNum(param1.damageValue);
            }
         }
         else if(param1.damageType == 1)
         {
            if(!param1.damage_double)
            {
               _loc3_ = NumberManager.getIns().getBaoJiNumber();
            }
            else
            {
               _loc3_ = NumberManager.getIns().getBaoJiNumber2();
            }
            _loc3_.setNum(param1.damageValue);
         }
         else if(param1.damageType == 2)
         {
            _loc3_ = NumberManager.getIns().getSanBi();
         }
         else if(param1.damageType == 3)
         {
            _loc3_ = new MiaoSaNumber(param1.damageValue);
         }
         addChild(_loc3_);
         BleedNumber.Count++;
         _loc3_.x = param1.bleedPos.x;
         _loc3_.y = param1.bleedPos.y;
         _loc3_.fly();
      }
      
      public function showHurtReal(param1:AttackInfoVO, param2:Boolean = true) : void
      {
         var _loc4_:* = undefined;
         if(UserVO(param1.hurtUser))
         {
            if(param1.hurtUser.isRobot && UserVO(param1.hurtUser).isUnionBossFriend)
            {
               if(BleedNumber.Count > 10)
               {
                  return;
               }
            }
         }
         if(UserVO(param1.attUser))
         {
            if(param1.attUser.isRobot && UserVO(param1.attUser).isUnionBossFriend)
            {
               if(BleedNumber.Count > 10)
               {
                  return;
               }
            }
         }
         if(param1.damageLittleReal == 0 || isNaN(param1.damageLittleReal))
         {
            return;
         }
         if(param2 && this._showAttInfoDelay)
         {
            _hurtReals.push(param1);
            return;
         }
         if(param1.damageType == 0)
         {
            if(param1.isBao)
            {
               return;
            }
            _loc4_ = NumberManager.getIns().getNumber();
            _loc4_.setNum(param1.damageLittleReal,"real_bleedNumber");
         }
         else if(param1.damageType == 1)
         {
            _loc4_ = NumberManager.getIns().getRealBaoJiNumber();
            _loc4_.setNum(param1.damageLittleReal);
         }
         else
         {
            if(param1.damageType == 2)
            {
               return;
            }
            if(param1.damageType == 3)
            {
               return;
            }
         }
         addChild(_loc4_);
         BleedNumber.Count++;
         var _loc3_:int = Math.random() > 0.5 ? 1 : -1;
         _loc4_.x = param1.bleedPos.x + Math.random() * 60 * _loc3_;
         _loc4_.y = param1.bleedPos.y - 10 + Math.random() * 30 * -1;
         _loc4_.fly();
      }
      
      public function showHitCombox(param1:AttackInfoVO) : void
      {
         if(!param1.attUser)
         {
            return;
         }
         if(param1.damageValue == 0)
         {
            return;
         }
         var _loc3_:UserVOBase = param1.attUser;
         var _loc2_:Boolean = true;
         if(!UserModelManager.getIns().isRole(param1.attUser.charId))
         {
            _loc2_ = false;
            if(param1.attUser.calHitcomboxAddUserVo)
            {
               _loc2_ = true;
               _loc3_ = param1.attUser.calHitcomboxAddUserVo;
            }
         }
         if(!_loc2_)
         {
            return;
         }
         var _loc4_:HitCombox = _hitComboxs[_loc3_.userId];
         if(!_loc4_ || _loc4_.Deleted)
         {
            _loc3_.hitCombo = 0;
            _loc4_ = new HitCombox(this,940 - 300,150);
            _loc4_.visible = _loc3_.isMe;
            GameFrame.juggler.add(_loc4_);
            _hitComboxs[_loc3_.userId] = _loc4_;
         }
         _loc3_.hitCombo++;
         _loc4_.setUserVo(_loc3_);
         if(_loc3_.hitComboMax < _loc3_.hitCombo)
         {
            _loc3_.hitComboMax = _loc3_.hitCombo;
         }
         BattleModelManager.getIns().levelInfo.hitComboMax = Math.max(BattleModelManager.getIns().levelInfo.hitComboMax,_loc3_.hitComboMax);
      }
      
      public function showAddHp(param1:AttackInfoVO) : void
      {
         var _loc2_:NewAddHpNumber = NumberManager.getIns().getAddHp();
         _loc2_.setNum(param1.damageValue);
         addChild(_loc2_);
         _loc2_.x = param1.bleedPos.x;
         _loc2_.y = param1.bleedPos.y;
         _loc2_.fly();
      }
      
      public function showAddMp(param1:AttackInfoVO) : void
      {
         var _loc3_:MpNumber = null;
         var _loc2_:int = 0;
         _loc2_ = param1.damageValue;
         if(param1.damageValue < 0)
         {
            _loc2_ *= -1;
         }
         _loc3_ = new MpNumber(_loc2_,param1.damageValue);
         addChild(_loc3_);
         _loc3_.x = param1.bleedPos.x;
         _loc3_.y = param1.bleedPos.y;
         _loc3_.fly();
      }
      
      public function showPowerIcon(param1:UserVO) : void
      {
         var _loc4_:int = 0;
         var _loc2_:BossBleed = null;
         var _loc3_:Boolean = false;
         if(param1 && param1.boss == 1)
         {
            _loc4_ = 0;
            while(_loc4_ < this._bossBleeds.length)
            {
               _loc2_ = this._bossBleeds[_loc4_];
               if(_loc2_ && _loc2_.userVo == param1)
               {
                  _loc3_ = true;
                  new PowerIcon(param1,this,342,int(_loc2_.y + _loc2_.height / 2 + 4),_loc2_);
                  break;
               }
               _loc4_++;
            }
         }
         else
         {
            new PowerIcon(param1,this,342,66);
         }
      }
      
      public function showBoss(param1:UserVOBase) : void
      {
         var _loc2_:int = 0;
         if(param1 && param1.screen > 0 && param1.screen != GameFrame.battleModelManager.levelInfo.nowScreen)
         {
            return;
         }
         if(param1 && (param1.boss == 1 || param1.boss == 11))
         {
            if(param1.boss == 1)
            {
               GameObjectPool.getIns().getGameObject("bossComing");
            }
            _loc2_ = 36;
            this._bossBleeds.push(new BossBleed(param1,this,940 / 2,_loc2_));
            this.resPosBossBleed();
         }
      }
      
      public function hideBoss(param1:UserVOBase) : void
      {
         var _loc3_:int = 0;
         var _loc2_:BossBleed = null;
         if(param1 && param1.boss == 1)
         {
            _loc3_ = 0;
            while(_loc3_ < this._bossBleeds.length)
            {
               _loc2_ = this._bossBleeds[_loc3_];
               if(_loc2_)
               {
                  _loc2_.visible = false;
               }
               _loc3_++;
            }
         }
      }
      
      private function resPosBossBleed() : void
      {
         var _loc3_:int = 0;
         var _loc1_:BossBleed = null;
         var _loc2_:int = 36;
         _loc3_ = 0;
         while(_loc3_ < this._bossBleeds.length)
         {
            _loc1_ = this._bossBleeds[_loc3_];
            if(_loc1_ && _loc1_.Deleted)
            {
               this._bossBleeds.splice(_loc3_,1);
               break;
            }
            if(_loc1_.y != _loc2_)
            {
               _loc1_.y = _loc2_;
            }
            _loc2_ += 50;
            _loc3_++;
         }
      }
      
      public function showCatchPetTip(param1:Object) : void
      {
         var _loc2_:Class = null;
         if(param1.hasIn)
         {
            if(!_catchPetTip)
            {
               _loc2_ = AssetManager.getIns().getClass("mission","catchPetTip") as Class;
               _catchPetTip = new Bitmap(new _loc2_());
               _catchPetTip.x = 940 / 2 - _catchPetTip.width / 2;
               _catchPetTip.y = 252;
               addChild(_catchPetTip);
            }
            else
            {
               _catchPetTip.visible = true;
            }
         }
         else if(_catchPetTip)
         {
            _catchPetTip.visible = false;
         }
      }
      
      public function updateUserVo(param1:UserVO) : void
      {
         var _loc3_:GameObject = null;
         var _loc6_:MovieClip = null;
         var _loc4_:CharEntity = null;
         var _loc7_:int = 0;
         var _loc5_:Point = null;
         var _loc2_:Number = NaN;
         _loc7_ = 0;
         if(param1 && param1.isMe == false && (param1.isPvP || param1.isQc))
         {
            _loc3_ = GameFrame.battleModelManager.getEntityByUserVo(param1);
            if(_loc3_)
            {
               _loc4_ = _loc3_.getComponent(CharEntity) as CharEntity;
               _loc7_ = 0;
               while(_loc7_ < this.locates.length)
               {
                  if(this.locates[_loc7_].uvo == param1)
                  {
                     _loc6_ = this.locates[_loc7_].mc;
                     break;
                  }
                  _loc7_++;
               }
               _loc5_ = _loc3_.localToGlobal(new Point());
               if(BattleTopLayer.RECT.containsPoint(_loc5_) == false)
               {
                  if(_loc5_.x < 0)
                  {
                     _loc6_.x = 65;
                  }
                  if(_loc5_.x > BattleTopLayer.RECT.width)
                  {
                     _loc6_.x = BattleTopLayer.RECT.width - 45;
                  }
                  _loc6_.visible = true;
                  _loc2_ = new Vector2D(_loc5_.x,_loc5_.y).subtract(new Vector2D(_loc6_.x,_loc6_.y)).angle2;
                  _loc6_.mc_arrow.mc.rotation = _loc2_;
               }
               else
               {
                  _loc6_.visible = false;
               }
               if(_loc4_ && (_loc4_.isHide && param1.campId != this._meCampId || _loc4_.userVo.isDie))
               {
                  _loc6_.visible = false;
               }
            }
            else
            {
               _loc7_ = 0;
               while(_loc7_ < this.locates.length)
               {
                  if(this.locates[_loc7_].uvo == param1)
                  {
                     _loc6_ = this.locates[_loc7_].mc;
                     _loc6_.visible = false;
                     break;
                  }
                  _loc7_++;
               }
            }
         }
         else if(this._bossBleeds.length > 0)
         {
            this.resPosBossBleed();
         }
      }
      
      public function onReleaseSkill(param1:SkillConfigVO) : void
      {
         var _loc2_:String = null;
         if(param1)
         {
            _loc2_ = AssetsURL.getDialogIcon(param1.dialogIcon);
            AssetManager.getIns().loadAsset(_loc2_,"pic",onSkillPicComplete,null,0,0,param1);
         }
      }
      
      private function createSKillPic(param1:SkillConfigVO) : void
      {
         if(_skillcoming)
         {
            _skillcoming.moveOut();
            _skillcoming = null;
         }
         var _loc4_:String = AssetsURL.getDialogIcon(param1.dialogIcon);
         var _loc3_:AssetItem = AssetManager.getIns().getAsset(_loc4_);
         AssetManager.getIns().addBattle(_loc3_);
         var _loc2_:SkillComing = new SkillComing(_loc3_.bitmap.bitmapData);
         this.addChild(_loc2_);
         _loc2_.Start();
         _skillcoming = _loc2_;
      }
      
      private function onSkillPicComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         AssetManager.getIns().addBattle(_loc2_);
         this.createSKillPic(_loc2_.param as SkillConfigVO);
      }
      
      public function addBuff(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:BossBleed = null;
         var _loc2_:BuffVO = param1 as BuffVO;
         _loc4_ = 0;
         while(_loc4_ < this._bossBleeds.length)
         {
            _loc3_ = this._bossBleeds[_loc4_];
            if(_loc3_ && _loc3_.userVo == _loc2_.receiveEntity.userVo)
            {
               _loc3_.addBuff(param1);
            }
            _loc4_++;
         }
      }
      
      public function delBuff(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:BossBleed = null;
         var _loc2_:BuffVO = param1 as BuffVO;
         _loc4_ = 0;
         while(_loc4_ < this._bossBleeds.length)
         {
            _loc3_ = this._bossBleeds[_loc4_];
            if(_loc3_ && _loc3_.userVo == _loc2_.receiveEntity.userVo)
            {
               _loc3_.delBuff(param1);
            }
            _loc4_++;
         }
      }
      
      override public function Destroy() : void
      {
         var _loc2_:BossBleed = null;
         var _loc1_:HitCombox = null;
         super.Destroy();
         if(_bossBleeds && _bossBleeds.length > 0)
         {
            while(_bossBleeds.length > 0)
            {
               _loc2_ = _bossBleeds.shift();
               _loc2_.Destroy();
            }
            _bossBleeds.length = 0;
         }
         if(_hitComboxs)
         {
            for(var _loc3_:String in _hitComboxs)
            {
               _loc1_ = _hitComboxs[_loc3_];
               _loc1_.Destroy();
               delete _hitComboxs[_loc3_];
            }
         }
         _bossBleeds = null;
         _hitCombox = null;
         _hitComboxs = null;
         _hitComboxs = null;
         _skillcoming = null;
         this.removeEventListener("enterFrame",this.onEnterFrame);
      }
   }
}

