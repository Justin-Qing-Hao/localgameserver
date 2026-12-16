package prefabs.scripts
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.Bone;
   import flash.utils.setTimeout;
   import models.managers.BattleModelManager;
   import nape.phys.BodyType;
   
   public class TriggerLev26_2Entity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var _floors:Array;
      
      private var _floorGameObjs:Array;
      
      private var _floorBones:Vector.<Bone>;
      
      private var _taget:GameObject;
      
      private var _floorWidth:Number;
      
      private var _floorHeight:Number;
      
      private var _correct:int;
      
      private var _rightBone:Bone;
      
      private var _leftBones:Vector.<Bone>;
      
      private var _tempCreated:Boolean;
      
      private var logic:Object;
      
      private var currWeight:int;
      
      private var delay4Time:Number;
      
      private var delay2Time:Number;
      
      private var currScore:int;
      
      private var _openItem:GameObject;
      
      private var currLefts:Vector.<Bone>;
      
      private var isDoing:Boolean;
      
      public function TriggerLev26_2Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = TriggerEntity(this.gameObject.getComponent(TriggerEntity)).objectVo;
         this.logic = JSON.parse(this._objectVo.properties.logic);
         this._floors = this.logic.floors;
         create();
         EventManager.on("evt_monsterDead",this.onEvtMonsterDead);
      }
      
      private function kkk() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            setTimeout(ttt,2000 + _loc1_ * 1000);
            _loc1_++;
         }
      }
      
      private function ttt() : void
      {
         EventManager.emit("evt_monsterDead",233703);
      }
      
      private function onEvtMonsterDead(param1:int) : void
      {
         var _loc2_:Bone = null;
         if(isDoing)
         {
            return;
         }
         var _loc4_:int = int(this.logic.monsterWeight[param1]);
         if(_loc4_ <= 0)
         {
            return;
         }
         this.currWeight += _loc4_;
         var _loc3_:DragonBoneAnimator = this._taget.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         if(!_loc3_)
         {
            return;
         }
         if(this.currWeight == this._correct)
         {
            isDoing = true;
            _loc3_.armature.animation.gotoAndPlay("idle1");
            this.currScore++;
            delay2Time = 2.664;
            _loc3_ = this._openItem.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
            _loc3_.armature.animation.gotoAndPlay("idle" + this.currScore);
            createBuffs();
         }
         else if(this.currWeight > this._correct)
         {
            isDoing = true;
            _loc3_.armature.animation.gotoAndPlay("idle3");
            delay4Time = 2.664;
         }
         if(this.currLefts.length > 0)
         {
            _loc2_ = this.currLefts.shift();
            if(_loc2_)
            {
               _loc2_.childArmature.animation.gotoAndPlay("w" + _loc4_);
            }
         }
      }
      
      private function create() : void
      {
         var _loc4_:int = 0;
         var _loc2_:Number = BattleModelManager.getIns().getRandom("");
         var _loc3_:* = 0;
         var _loc1_:Array = this.logic.weight;
         if(_loc1_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               _loc2_ -= _loc1_[_loc4_];
               if(_loc2_ <= 0)
               {
                  _loc3_ = _loc4_;
                  break;
               }
               _loc4_++;
            }
         }
         else
         {
            _loc3_ = int(_loc2_ * 3);
         }
         if(this.logic.hasOwnProperty("firstWeight"))
         {
            _loc3_ = int(this.logic.firstWeight);
            delete this.logic.firstWeight;
         }
         _correct = 4 + _loc3_;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc9_:GameObject = null;
         var _loc8_:Array = null;
         var _loc13_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:RigidBody = null;
         var _loc2_:DragonBoneAnimator = null;
         var _loc5_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Bone = null;
         var _loc11_:DragonBoneAnimator = null;
         var _loc12_:DragonBoneAnimator = null;
         super.doInAdvance(param1);
         if(!this._taget)
         {
            _loc8_ = String(this._objectVo.properties["conditionObjectNames"]).split(";");
            _loc13_ = 0;
            while(_loc13_ < _loc8_.length)
            {
               this._taget = GameObject.FindGameObjectByName(_loc8_[_loc13_]);
               _loc13_++;
            }
         }
         if(!this._taget)
         {
            return;
         }
         if(!this._openItem)
         {
            this._openItem = GameObject.FindGameObjectByName(this.logic.openItem);
         }
         if(!_floorGameObjs)
         {
            _loc7_ = 0;
            while(_loc7_ < this._floors.length)
            {
               _loc9_ = GameObject.FindGameObjectByName(this._floors[_loc7_]);
               if(_loc9_)
               {
                  if(!this._floorGameObjs)
                  {
                     this._floorGameObjs = [];
                  }
                  _loc4_ = _loc9_.getComponent(RigidBody) as RigidBody;
                  _loc4_.body.type = BodyType.KINEMATIC;
                  _loc4_.collisionMask = ~0x80;
                  _floorWidth = _loc4_.body.bounds.width / 2;
                  _floorHeight = _loc4_.body.bounds.height / 2;
                  this._floorGameObjs.push(_loc9_);
               }
               _loc7_++;
            }
         }
         if(!_floorBones)
         {
            _loc2_ = this._taget.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
            if(_loc2_)
            {
               _floorBones = new Vector.<Bone>();
               _loc5_ = 0;
               while(_loc5_ < this._floors.length)
               {
                  _floorBones.push(_loc2_.armature.getBone(this._floors[_loc5_]));
                  _loc5_++;
               }
               _rightBone = _loc2_.armature.getBone("右1");
               _leftBones = new Vector.<Bone>();
               _loc10_ = 0;
               while(_loc10_ < 6)
               {
                  _leftBones.push(_loc2_.armature.getBone("左" + (_loc10_ + 1)));
                  _loc10_++;
               }
               this.currLefts = _leftBones.concat();
            }
         }
         if(_floorGameObjs && _floorBones)
         {
            _loc6_ = 0;
            while(_loc6_ < _floorGameObjs.length)
            {
               _loc9_ = _floorGameObjs[_loc6_];
               _loc3_ = _floorBones[_loc6_];
               _loc9_.setPositionXY(this._taget.Position.x + _loc3_.global.x - this._floorWidth,this._taget.Position.y + _loc3_.global.y - this._floorHeight);
               _loc6_++;
            }
         }
         if(delay2Time > 0)
         {
            delay2Time -= param1;
            if(delay2Time <= 0)
            {
               reInit();
               _loc11_ = this._taget.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
               if(this.currScore < this.logic.score)
               {
                  create();
                  _loc11_.armature.animation.gotoAndPlay("idle2");
               }
               else
               {
                  _rightBone.armature.animation.gotoAndPlay("idle");
                  _loc11_.armature.animation.gotoAndPlay("dead");
                  finish();
               }
            }
         }
         else if(delay4Time > 0)
         {
            delay4Time -= param1;
            if(delay4Time <= 0)
            {
               reInit();
               create();
               _loc12_ = this._taget.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
               _loc12_.armature.animation.gotoAndPlay("idle4");
            }
         }
         if(_correct > 0 && !_tempCreated)
         {
            _tempCreated = true;
            if(_rightBone.childArmature.animation.movementID != "w" + _correct)
            {
               _rightBone.childArmature.animation.gotoAndPlay("w" + _correct);
            }
         }
      }
      
      private function reInit() : void
      {
         var _loc1_:int = 0;
         _correct = 0;
         _tempCreated = false;
         this.currWeight = 0;
         _loc1_ = 0;
         while(_loc1_ < _leftBones.length)
         {
            _leftBones[_loc1_].childArmature.animation.gotoAndPlay("idle");
            _loc1_++;
         }
         this.currLefts = _leftBones.concat();
         isDoing = false;
      }
      
      private function finish() : void
      {
         var _loc2_:Vector.<GameObject> = undefined;
         var _loc6_:int = 0;
         var _loc5_:GameObject = null;
         var _loc4_:CharEntity = null;
         var _loc3_:int = 0;
         var _loc1_:GameObject = null;
         EventManager.off("evt_monsterDead",this.onEvtMonsterDead);
         _loc2_ = BattleModelManager.getIns().getCamp2();
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc5_ = _loc2_[_loc6_];
            if(_loc5_)
            {
               _loc4_ = _loc5_.getComponent(CharEntity) as CharEntity;
               if(_loc4_)
               {
                  _loc4_.userVo.SetHp(0);
                  _loc4_.userVo.isAlwayRevive = false;
                  _loc4_.userVo.isKillBySelf = true;
               }
            }
            _loc6_++;
         }
         this.gameObject.RemoveComponent(this);
         if(_floorGameObjs)
         {
            _loc3_ = 0;
            while(_loc3_ < _floorGameObjs.length)
            {
               _loc1_ = _floorGameObjs[_loc3_];
               _loc1_.Destroy();
               _loc3_++;
            }
            _floorGameObjs.length = 0;
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      private function createBuffs() : void
      {
         var _loc3_:* = null;
         var _loc2_:GameObject = null;
         var _loc7_:int = 0;
         var _loc4_:CharEntity = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc1_:Array = this.logic.correctAddBuffs || [];
         if(_loc1_.length == 0)
         {
            return;
         }
         var _loc6_:Vector.<GameObject> = BattleModelManager.getIns().getManMeCamp(1);
         var _loc5_:Vector.<GameObject> = new Vector.<GameObject>();
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc2_ = _loc6_[_loc7_];
            if(_loc2_.tags.indexOf("man") > -1)
            {
               _loc4_ = _loc2_.getComponent(CharEntity) as CharEntity;
               if(_loc4_ && _loc4_.userVo)
               {
                  _loc9_ = 0;
                  while(_loc9_ < _loc1_.length)
                  {
                     _loc8_ = int(_loc1_[_loc9_]);
                     BuffManager.getIns().createBuffs(_loc8_,_loc2_,_loc4_);
                     _loc9_++;
                  }
               }
            }
            _loc7_++;
         }
      }
      
      override public function Destroy() : void
      {
         EventManager.off("evt_monsterDead",this.onEvtMonsterDead);
         this._floorGameObjs = null;
         this._floorBones = null;
         this._leftBones = null;
         this.currLefts = null;
         this.logic = null;
         this._taget = null;
         this._openItem = null;
         this._rightBone = null;
         this._floors = null;
         this._correct = 0;
         this._tempCreated = false;
         this.currWeight = 0;
         super.Destroy();
      }
   }
}

