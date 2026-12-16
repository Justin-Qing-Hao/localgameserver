package viewers.entitys.weapons
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.ZSort;
   import dragonBones.Armature;
   import dragonBones.factories.NativeFactory;
   import models.managers.DragonBoneManager;
   import models.vo.UserVO;
   import models.vo.players.ItemVo;
   import prefabs.scripts.MagicWeaponEntity;
   
   public class FuYaoSuo extends MagicWeaponEntity
   {
      
      private var _targets:Array;
      
      private var _links:Array = [];
      
      private var sword3:GameObject;
      
      private var _tempDistance:Vector2D;
      
      private var fyBuffId:Number;
      
      private var offset:Array;
      
      private var maxDistance:Number;
      
      private var effect1Buffs:Object;
      
      private var _skill1_3s:Array;
      
      public function FuYaoSuo(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int, param7:ItemVo, param8:LevelParam = null)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.sword3 = new GameObject();
         this.sword3.Awake();
         this.sword3.zSort = ZSort.getManStartZ() + 20000;
         this.sword3.orientation = "scalex";
         GameFrame.scene.addChild(this.sword3);
         _tempDistance = Vector2D.getV2();
         _skill1_3s = [];
         this.offset = [0,0];
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         followLink();
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         super.onAttacked(param1,param2,param3);
         checkBuff(param2);
      }
      
      private function checkBuff(param1:EntityBase) : void
      {
         var _loc7_:int = 0;
         var _loc5_:NativeFactory = null;
         var _loc2_:DragonBoneAnimator = null;
         var _loc4_:Armature = null;
         var _loc6_:GameObject = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:BuffVO = BuffManager.getIns().getEntityBuffByBuffConfigId(param1,fyBuffId);
         if(_loc3_ && _loc3_.sendEntity == this)
         {
            _loc7_ = 0;
            while(_loc7_ < _links.length)
            {
               if(this._links[_loc7_])
               {
                  if(_links[_loc7_].end.Id == param1.gameObject.Id)
                  {
                     return;
                  }
               }
               _loc7_++;
            }
            _loc5_ = manRes.DragonFactorys[0];
            _loc2_ = new DragonBoneAnimator();
            _loc4_ = _loc5_.buildArmature("skill1_2");
            _loc2_.addArmature(_loc4_);
            DragonBoneManager.getIns().addOtherArmature(_loc4_);
            _loc2_.Fps = 30;
            _loc2_.init();
            _loc2_.Play("skill1_2");
            _loc6_ = new GameObject();
            _loc6_.addComponent(_loc2_);
            _loc6_.setPositionXY(0,0);
            this.sword3.addChildAt(_loc6_,0);
            _loc6_.start();
            _loc6_.Awake();
            _links.push({
               "start":this._par,
               "end":param1.gameObject,
               "linkGa":_loc6_,
               "buff":_loc3_,
               "offset":offset || [0,0]
            });
         }
      }
      
      override protected function onCdOK() : void
      {
         super.onCdOK();
      }
      
      override protected function onRleaseSkill(param1:SkillConfigVO) : void
      {
         super.onRleaseSkill(param1);
         clearLink();
         _links.length = 0;
         if(param1.custom && isNaN(this.fyBuffId))
         {
            this.fyBuffId = param1.custom.fyBuffId;
            this.maxDistance = param1.custom.maxDistance;
            this.offset = param1.custom.offset;
            this.effect1Buffs = param1.custom.effect1Buffs;
         }
      }
      
      override public function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void
      {
         super.RelaseSkill(param1,param2,param3);
      }
      
      override public function CheckRing(param1:SkillParam) : void
      {
      }
      
      private function followLink() : void
      {
         var _loc8_:int = 0;
         var _loc9_:Boolean = false;
         var _loc13_:GameObject = null;
         var _loc14_:Array = null;
         var _loc16_:GameObject = null;
         var _loc4_:GameObject = null;
         var _loc2_:BuffVO = null;
         var _loc3_:CharEntity = null;
         var _loc11_:Boolean = false;
         var _loc5_:int = 0;
         var _loc15_:NativeFactory = null;
         var _loc6_:GameObject = null;
         var _loc7_:Boolean = false;
         var _loc12_:Armature = null;
         var _loc10_:DragonBoneAnimator = null;
         var _loc1_:Armature = null;
         if(!_par)
         {
            clearLink();
            return;
         }
         if(_par.deleted)
         {
            clearLink();
            return;
         }
         this.sword3.setPositionXY(_par.Position.x,_par.Position.y + this.offset[1]);
         _loc8_ = 0;
         while(_loc8_ < this._links.length)
         {
            if(this._links[_loc8_])
            {
               _loc9_ = false;
               _loc13_ = this._links[_loc8_].start;
               _loc14_ = this._links[_loc8_].offset;
               _loc16_ = this._links[_loc8_].end;
               _loc4_ = this._links[_loc8_].linkGa;
               _tempDistance.setXY(_loc16_.Position.x - _loc13_.Position.x,_loc16_.Position.y + _loc14_[1] - (_loc13_.Position.y + _loc14_[1]));
               _loc4_.rotation = 0;
               _loc4_.scaleX = 1;
               _loc4_.width = _tempDistance.length;
               _loc4_.rotation = _tempDistance.angle2;
               _loc2_ = this._links[_loc8_].buff;
               if(_loc2_ && _loc2_.Deleted)
               {
                  _loc9_ = true;
               }
               if(_loc13_.deleted || _loc16_.deleted)
               {
                  _loc9_ = true;
               }
               if(_tempDistance.length > this.maxDistance)
               {
                  _loc9_ = true;
                  _loc3_ = _loc16_.getComponent(CharEntity) as CharEntity;
                  if(_loc3_)
                  {
                     _loc11_ = true;
                     if(_loc3_.manConfig.superArmor || _loc3_.isWudi())
                     {
                        _loc11_ = false;
                     }
                     BuffManager.getIns().delBuff(_loc2_);
                     if(_loc11_)
                     {
                        _loc5_ = 0;
                        while(_loc5_ < this.effect1Buffs.length)
                        {
                           BuffManager.getIns().createBuffs(this.effect1Buffs[_loc5_],this._par,_loc3_);
                           _loc5_++;
                        }
                     }
                  }
                  _loc15_ = manRes.DragonFactorys[0];
                  _loc7_ = false;
                  if(_skill1_3s.length > 0)
                  {
                     _loc6_ = _skill1_3s[0];
                     _loc12_ = DragonBoneAnimator(_loc6_.getComponent(DragonBoneAnimator)).armature;
                     if(_loc12_.animation.isPlaying == false)
                     {
                        _loc7_ = true;
                        _skill1_3s.shift();
                        _skill1_3s.push(_loc6_);
                        _loc12_.animation.gotoAndPlay("skill1_3");
                     }
                  }
                  if(!_loc7_)
                  {
                     _loc10_ = new DragonBoneAnimator();
                     _loc1_ = _loc15_.buildArmature("skill1_3");
                     _loc10_.addArmature(_loc1_);
                     DragonBoneManager.getIns().addOtherArmature(_loc1_);
                     _loc10_.Fps = 30;
                     _loc10_.init();
                     _loc10_.Play("skill1_3");
                     _loc6_ = new GameObject();
                     _loc6_.addComponent(_loc10_);
                     _loc6_.start();
                     _loc6_.Awake();
                     GameFrame.scene.addChild(_loc6_);
                     _skill1_3s.push(_loc6_);
                  }
                  _loc6_.rotation = _tempDistance.angle2;
                  _loc6_.setPositionXY(_par.Position.x + _loc14_[0] * _par.DirectionX,_par.Position.y + _loc14_[1]);
               }
               if(_loc9_)
               {
                  this._links[_loc8_] = null;
                  _loc4_.Destroy();
               }
            }
            _loc8_++;
         }
      }
      
      override public function Follow(param1:UserVO) : void
      {
         super.Follow(param1);
      }
      
      private function clearLink() : void
      {
         var _loc3_:int = 0;
         var _loc1_:GameObject = null;
         var _loc2_:GameObject = null;
         _loc3_ = 0;
         while(_loc3_ < this._links.length)
         {
            if(this._links[_loc3_])
            {
               _loc1_ = this._links[_loc3_].start;
               _loc2_ = this._links[_loc3_].linkGa;
               _loc2_.Destroy();
            }
            _loc3_++;
         }
         this._links.length = 0;
      }
      
      override public function OnDestroy() : void
      {
         var _loc1_:GameObject = null;
         clearLink();
         if(_skill1_3s)
         {
            while(_skill1_3s.length > 0)
            {
               _loc1_ = _skill1_3s.shift();
               _loc1_.Destroy();
            }
            _skill1_3s = null;
         }
         if(_tempDistance)
         {
            _tempDistance.dispose();
            _tempDistance = null;
         }
         super.OnDestroy();
      }
   }
}

