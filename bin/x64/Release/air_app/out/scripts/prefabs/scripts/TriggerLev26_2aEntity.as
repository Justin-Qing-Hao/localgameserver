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
   
   public class TriggerLev26_2aEntity extends ComponentBase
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
      
      private var delayOpenTime:Number;
      
      private var currScore:int;
      
      private var _openItem:GameObject;
      
      private var currLefts:Vector.<Bone>;
      
      private var isDoing:Boolean;
      
      private var _idle1StayTime:Number;
      
      private var isComplete:Boolean;
      
      public function TriggerLev26_2aEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = TriggerEntity(this.gameObject.getComponent(TriggerEntity)).objectVo;
         this.logic = JSON.parse(this._objectVo.properties.logic);
         this._floors = this.logic.floors;
         EventManager.on("evt_monsterDead",this.onEvtMonsterDead);
         _correct = this.logic.correctWeight || 1;
         _idle1StayTime = this.logic.idle1StayTime || 3;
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
         EventManager.emit("evt_monsterDead",233701);
      }
      
      private function onEvtMonsterDead(param1:int) : void
      {
         var _loc2_:Bone = null;
         if(!this.active || isComplete)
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
            delayOpenTime = _idle1StayTime;
         }
         else if(this.currWeight > this._correct)
         {
            isComplete = true;
            EventManager.off("evt_monsterDead",this.onEvtMonsterDead);
            if(delayOpenTime > 0)
            {
               delayOpenTime = 0;
               _loc3_.armature.animation.gotoAndPlay("idle2");
            }
            else
            {
               _loc3_.armature.animation.gotoAndPlay("idle3");
            }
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
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc6_:GameObject = null;
         var _loc4_:Array = null;
         var _loc11_:int = 0;
         var _loc10_:int = 0;
         var _loc5_:RigidBody = null;
         var _loc3_:DragonBoneAnimator = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:Bone = null;
         super.doInAdvance(param1);
         if(!this._taget)
         {
            _loc4_ = String(this._objectVo.properties["conditionObjectNames"]).split(";");
            _loc11_ = 0;
            while(_loc11_ < _loc4_.length)
            {
               this._taget = GameObject.FindGameObjectByName(_loc4_[_loc11_]);
               _loc11_++;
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
            _loc10_ = 0;
            while(_loc10_ < this._floors.length)
            {
               _loc6_ = GameObject.FindGameObjectByName(this._floors[_loc10_]);
               if(_loc6_)
               {
                  if(!this._floorGameObjs)
                  {
                     this._floorGameObjs = [];
                  }
                  _loc5_ = _loc6_.getComponent(RigidBody) as RigidBody;
                  _loc5_.body.type = BodyType.KINEMATIC;
                  _loc5_.collisionMask = ~0x80;
                  _floorWidth = _loc5_.body.bounds.width / 2;
                  _floorHeight = _loc5_.body.bounds.height / 2;
                  this._floorGameObjs.push(_loc6_);
               }
               _loc10_++;
            }
         }
         if(!_floorBones)
         {
            _loc3_ = this._taget.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
            if(_loc3_)
            {
               _floorBones = new Vector.<Bone>();
               _loc7_ = 0;
               while(_loc7_ < this._floors.length)
               {
                  _floorBones.push(_loc3_.armature.getBone(this._floors[_loc7_]));
                  _loc7_++;
               }
               _rightBone = _loc3_.armature.getBone("右1");
               _leftBones = new Vector.<Bone>();
               _loc9_ = 0;
               while(_loc9_ < 6)
               {
                  _leftBones.push(_loc3_.armature.getBone("左" + (_loc9_ + 1)));
                  _loc9_++;
               }
               this.currLefts = _leftBones.concat();
            }
         }
         if(_floorGameObjs && _floorBones)
         {
            _loc8_ = 0;
            while(_loc8_ < _floorGameObjs.length)
            {
               _loc6_ = _floorGameObjs[_loc8_];
               _loc2_ = _floorBones[_loc8_];
               _loc6_.setPositionXY(this._taget.Position.x + _loc2_.global.x - this._floorWidth,this._taget.Position.y + _loc2_.global.y - this._floorHeight);
               _loc8_++;
            }
         }
         if(delayOpenTime > 0)
         {
            delayOpenTime -= param1;
            if(delayOpenTime <= 0)
            {
               if(this.currWeight == this._correct)
               {
                  finish();
               }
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
      
      private function finish() : void
      {
         if(this._openItem)
         {
            this._openItem.TriggerIn(this.gameObject);
         }
         this._openItem = null;
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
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

