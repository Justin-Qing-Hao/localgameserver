package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.ZSort;
   import dragonBones.Armature;
   import dragonBones.factories.NativeFactory;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.geom.Matrix;
   import models.managers.DragonBoneManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E970201 extends MonsterEntity
   {
      
      private var _targets:Array;
      
      private var currTaget:GameObject;
      
      private var _links:Array = [];
      
      private var sword3:GameObject;
      
      private var _tempDistance:Vector2D;
      
      public function E970201(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function onAttacked(param1:SkillParam, param2:EntityBase, param3:AttackInfoVO) : void
      {
         var _loc5_:Number = NaN;
         var _loc9_:BitmapData = null;
         var _loc8_:Matrix = null;
         var _loc7_:Animator = null;
         var _loc12_:Shape = null;
         var _loc4_:GameObject = null;
         var _loc6_:Object = null;
         var _loc10_:Object = null;
         var _loc11_:int = 0;
         super.onAttacked(param1,param2,param3);
         if(param1.shootAssetLink == "attack1_1" && CurrentState == "skill3")
         {
            _loc5_ = 400;
            _loc9_ = new BitmapData(_loc5_,_loc5_,true,0);
            _loc8_ = new Matrix();
            if(!(param2.userVo && param2.userVo.isMonsterTransforming))
            {
               param2.gameObject.advanceTime(0.033);
            }
            _loc7_ = param2.gameObject.getComponent(Animator) as Animator;
            if(_loc7_)
            {
               _loc8_.ty = _loc7_.Display.height;
               _loc8_.tx = _loc5_ / 2;
               _loc9_.draw(_loc7_.Display,_loc8_);
            }
            _loc12_ = new Shape();
            _loc8_ = _loc8_.clone();
            _loc8_.a = 1;
            _loc8_.b = 0;
            _loc8_.c = 0;
            _loc8_.d = 1;
            _loc8_.tx *= -1;
            _loc8_.ty *= -1;
            _loc12_.graphics.beginBitmapFill(_loc9_,_loc8_,false,true);
            _loc12_.graphics.drawRect(-_loc9_.width / 2,_loc8_.ty,_loc9_.width,_loc9_.height);
            _loc4_ = new GameObject();
            _loc4_.setPosition(param2.GetPosition().clone());
            _loc4_.zSort = param2.gameObject.zSort + 1;
            _loc6_ = param1.skillConfig.custom;
            _loc10_ = JSON.parse(JSON.stringify(_loc6_));
            _loc11_ = this._animator.currentFrame;
            _loc10_.stayTotalFrame = 45 - (_loc11_ + _loc10_.flyTotalFrame) + _loc10_.stayTotalFrame;
            _loc4_.addComponent(new FrogDuzi3(_loc12_,param2 as CharEntity,this,_loc9_,_loc10_));
            GameFrame.scene.addChild(_loc4_);
            _loc4_.start();
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc5_:Object = null;
         var _loc4_:BuffVO = null;
         var _loc7_:NativeFactory = null;
         var _loc9_:int = 0;
         var _loc3_:DragonBoneAnimator = null;
         var _loc6_:Armature = null;
         var _loc8_:GameObject = null;
         super.ToAttack(param1,param2);
         if(param1 == "skill5")
         {
            clearLink();
            _links.length = 0;
            getTarget();
            if(this._targets.length > 0)
            {
               _loc5_ = this.manConfig.custom.skill5;
               currTaget = _targets[0];
               BuffManager.getIns().createBuffs(_loc5_.buffId,this,currTaget.getComponent(CharEntity) as CharEntity,null,null,null,{
                  "targets":this._targets,
                  "damgeRatio":_loc5_.damgeRatio || 2
               });
               _loc4_ = BuffManager.getIns().getEntityBuffByBuffConfigId(currTaget.getComponent(CharEntity) as CharEntity,_loc5_.buffId);
               if(_loc4_ && this._targets.length > 1)
               {
                  _loc7_ = manRes.DragonFactorys[2];
                  _loc9_ = 1;
                  while(_loc9_ < this._targets.length)
                  {
                     _loc3_ = new DragonBoneAnimator();
                     _loc6_ = _loc7_.buildArmature("skill5_2");
                     _loc3_.addArmature(_loc6_);
                     DragonBoneManager.getIns().addOtherArmature(_loc6_);
                     _loc3_.Fps = 30;
                     _loc3_.init();
                     _loc3_.Play("skill5_2");
                     _loc8_ = new GameObject();
                     _loc8_.addComponent(_loc3_);
                     _loc8_.setPositionXY(0,0);
                     this.sword3.addChildAt(_loc8_,0);
                     _loc8_.start();
                     _loc8_.Awake();
                     _links.push({
                        "start":currTaget,
                        "end":this._targets[_loc9_],
                        "linkGa":_loc8_,
                        "buff":_loc4_,
                        "offset":_loc5_.offset || [0,0]
                     });
                     _loc9_++;
                  }
               }
            }
         }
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
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         followLink();
      }
      
      private function followLink() : void
      {
         var _loc1_:Boolean = false;
         var _loc7_:int = 0;
         var _loc3_:GameObject = null;
         var _loc5_:Array = null;
         var _loc6_:GameObject = null;
         var _loc4_:GameObject = null;
         var _loc2_:BuffVO = null;
         _loc7_ = 0;
         while(_loc7_ < this._links.length)
         {
            _loc3_ = this._links[_loc7_].start;
            _loc5_ = this._links[_loc7_].offset;
            if(_loc7_ == 0)
            {
               this.sword3.setPositionXY(_loc3_.Position.x,_loc3_.Position.y + _loc5_[1]);
            }
            _loc6_ = this._links[_loc7_].end;
            _loc4_ = this._links[_loc7_].linkGa;
            _tempDistance.setXY(_loc6_.Position.x - _loc3_.Position.x,_loc6_.Position.y + _loc5_[1] - (_loc3_.Position.y + _loc5_[1]));
            _loc4_.rotation = 0;
            _loc4_.scaleX = 1;
            _loc4_.width = _tempDistance.length;
            _loc4_.rotation = _tempDistance.angle2;
            _loc2_ = this._links[_loc7_].buff;
            if(_loc2_ && _loc2_.Deleted)
            {
               _loc1_ = true;
            }
            if(_loc3_.deleted || _loc6_.deleted)
            {
               _loc1_ = true;
            }
            _loc7_++;
         }
         if(_loc1_)
         {
            clearLink();
         }
      }
      
      private function clearLink() : void
      {
         var _loc3_:int = 0;
         var _loc1_:GameObject = null;
         var _loc2_:GameObject = null;
         _loc3_ = 0;
         while(_loc3_ < this._links.length)
         {
            _loc1_ = this._links[_loc3_].start;
            _loc2_ = this._links[_loc3_].linkGa;
            _loc2_.Destroy();
            _loc3_++;
         }
         this._links.length = 0;
      }
      
      private function getTarget() : void
      {
         var _loc2_:GameObject = null;
         var _loc6_:int = 0;
         var _loc5_:UserVO = null;
         var _loc1_:GameObject = null;
         var _loc3_:Array = [];
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc6_ = 0;
            while(_loc6_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc5_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc6_]);
               if(_loc5_ && _loc5_.isDie == false && _loc5_.isNotJoinBattle == false)
               {
                  _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(_loc5_);
                  _loc3_.push(_loc2_);
               }
               _loc6_++;
            }
         }
         var _loc4_:int = GameFrame.battleModelManager.getRandom("e970191") * _loc3_.length;
         if(_loc3_.length > 0)
         {
            _loc2_ = _loc3_[_loc4_];
            _loc1_ = _loc3_[_loc4_];
            _loc3_.splice(_loc4_,1);
            _loc3_.unshift(_loc1_);
         }
         if(!_loc2_)
         {
            _loc2_ = UserModelManager.getIns().getPlayerHorses();
            if(_loc2_)
            {
               _loc3_.push(_loc2_);
            }
         }
         this._targets = _loc3_;
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
      }
      
      override public function OnDestroy() : void
      {
         var _loc3_:Vector.<GameObject> = undefined;
         var _loc5_:int = 0;
         var _loc2_:GameObject = null;
         var _loc4_:CharEntity = null;
         clearLink();
         if(this.sword3)
         {
            this.sword3.Destroy();
            this.sword3 = null;
         }
         this.currTaget = null;
         if(_tempDistance)
         {
            _tempDistance.dispose();
            _tempDistance = null;
         }
         var _loc1_:Array = this.manConfig.custom.deadRemoveCamp1BuffIds;
         if(_loc1_)
         {
            _loc3_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(this.gameObject);
            if(_loc3_.length > 0)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc3_.length)
               {
                  _loc2_ = _loc3_[_loc5_];
                  if(_loc2_)
                  {
                     _loc4_ = _loc2_.getComponent(CharEntity) as CharEntity;
                     if(_loc4_)
                     {
                        BuffManager.getIns().removeEntityBuffByBuffId(_loc4_,_loc1_);
                     }
                  }
                  _loc5_++;
               }
            }
         }
         super.OnDestroy();
      }
   }
}

