package prefabs.scripts
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import dragonBones.Armature;
   import dragonBones.events.AnimationEvent;
   
   public class HaloEatBeans extends ComponentBase
   {
      
      private var control:HaloGameEatBeansControlEntity;
      
      private var turnActions:Array;
      
      private var checkBuff:int;
      
      private var _isEnter:Boolean;
      
      public function HaloEatBeans()
      {
         super();
      }
      
      public function get isEnter() : Boolean
      {
         return _isEnter;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._isEnter = true;
         this.checkBuff = this.gameObject.objectVo.properties.checkBuff;
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc5_:CharEntity = null;
         var _loc6_:int = 0;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:BuffVO = null;
         var _loc2_:Boolean = false;
         if(this._isEnter)
         {
            return;
         }
         super.OnSensorEnter(param1);
         if(param1.otherGameObject.tags.indexOf("player") > -1 || param1.otherGameObject.tags.indexOf("horse") > -1)
         {
            this._isEnter = true;
            _loc5_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
            _loc6_ = 0;
            _loc4_ = this.control.buffs;
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               if(_loc4_[_loc8_] != this.checkBuff)
               {
                  _loc6_ = int(_loc4_[_loc8_]);
                  break;
               }
               _loc8_++;
            }
            _loc9_ = 0;
            while(_loc9_ < _loc4_.length)
            {
               _loc3_ = int(_loc4_[_loc9_]);
               _loc7_ = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc5_,this.checkBuff);
               if(_loc3_ == this.checkBuff && !_loc7_)
               {
                  BuffManager.getIns().createBuffs(_loc6_,_loc5_,_loc5_);
               }
               else if(_loc3_ == this.checkBuff && _loc7_)
               {
                  _loc2_ = _loc7_.removeChildren(this.checkBuff,1);
                  if(_loc2_)
                  {
                     _loc7_.receiveEntity.updateBuffVoNoEffect(_loc7_);
                  }
                  else
                  {
                     BuffManager.getIns().removeEntityBuffByBuffId(_loc5_,_loc4_);
                  }
               }
               _loc9_++;
            }
            this.touch_dead();
         }
      }
      
      public function setControl(param1:HaloGameEatBeansControlEntity) : void
      {
         this.control = param1;
      }
      
      private function touch_dead() : void
      {
         var _loc1_:DragonBoneAnimator = this.gameObject.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         if(_loc1_)
         {
            _loc1_.Play("touch_dead");
         }
      }
      
      public function Appear(param1:Array) : void
      {
         this._isEnter = true;
         this.turnActions = param1;
         var _loc2_:DragonBoneAnimator = this.gameObject.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         if(_loc2_)
         {
            _loc2_.Play(this.turnActions[0]);
            _loc2_.armature.addEventListener("complete",this.onAppearAniComplete);
         }
      }
      
      protected function onAppearAniComplete(param1:AnimationEvent) : void
      {
         this._isEnter = false;
         var _loc2_:Armature = param1.target as Armature;
         if(_loc2_)
         {
            _loc2_.removeEventListener("complete",this.onAppearAniComplete);
            _loc2_.animation.gotoAndPlay(this.turnActions[1]);
         }
      }
      
      public function Turn_dead() : void
      {
         this._isEnter = true;
         var _loc1_:DragonBoneAnimator = this.gameObject.getComponent(DragonBoneAnimator) as DragonBoneAnimator;
         if(_loc1_)
         {
            _loc1_.Play("turn_dead");
         }
      }
   }
}

