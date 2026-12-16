package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E700806 extends MonsterEntity
   {
      
      private var _curTime:Number;
      
      private var _sons:Array;
      
      private var _isBack:Boolean;
      
      private var skillLev:int;
      
      private var buffToMids:Array;
      
      private var buffId:Number;
      
      private var _isRelease:Boolean;
      
      public function E700806(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc5_:Vector.<GameObject> = undefined;
         var _loc6_:int = 0;
         var _loc3_:GameObject = null;
         var _loc4_:ManEntity = null;
         var _loc2_:Number = NaN;
         super.doInAdvance(param1);
         if(CurrentState == "skill1" && this._animator.currentFrame >= 16 && this._isRelease == false)
         {
            this._isRelease = true;
            _loc5_ = GameFrame.battleModelManager.getCamp2();
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc3_ = _loc5_[_loc6_];
               if(_loc3_)
               {
                  _loc4_ = _loc3_.getComponent(ManEntity) as ManEntity;
                  if(_loc4_ && _loc4_.userVo && this.buffToMids.indexOf(_loc4_.userVo.configVo.id) > -1)
                  {
                     _loc2_ = this.buffId * 100 + this.skillLev;
                     BuffManager.getIns().createBuffs(_loc2_,this.gameObject,_loc4_);
                  }
               }
               _loc6_++;
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:GameObject = null;
         var _loc3_:ManEntity = null;
         var _loc2_:Object = null;
         super.doIn1Second();
         if(GameFrame.time - this._curTime >= 15 && _isBack == false)
         {
            this._isBack = true;
            this._curTime = GameFrame.time;
            _loc1_ = 0;
            _loc5_ = 0;
            while(_loc5_ < this._sons.length)
            {
               _loc4_ = this._sons[_loc5_];
               if(_loc4_ && !_loc4_.deleted)
               {
                  _loc1_++;
                  _loc3_ = _loc4_.getComponent(ManEntity) as ManEntity;
                  if(_loc3_)
                  {
                     _loc3_.ToAttack("skill1");
                     GameFrame.juggler.delayCall(this.move,0.33,_loc4_);
                  }
               }
               _loc5_++;
            }
            if(_loc1_ > 9)
            {
               _loc1_ = 9;
            }
            this.skillLev = _loc1_;
            this.getSkillByAc("skill1").level = _loc1_;
            _loc2_ = this.getSkillByAc("skill1").custom;
            this.buffToMids = _loc2_.buffToMids;
            this.buffId = _loc2_.buffId;
            if(_loc1_ == 0)
            {
               this.gameObject.Destroy();
            }
         }
      }
      
      private function move(param1:GameObject) : void
      {
         var _loc3_:Number = 0.5;
         var _loc5_:Vector2D = this.GetPosition().subtract(param1.Position);
         var _loc7_:Number = _loc5_.length;
         var _loc4_:Number = _loc7_ / _loc3_;
         _loc5_.normalize();
         var _loc2_:Vector2D = _loc5_.multiply(_loc4_);
         var _loc6_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         if(_loc6_)
         {
            _loc6_.setMaxVelocity(Vector2D.weak(_loc4_,0));
            _loc6_.AddOtherVelocity(_loc2_);
         }
         GameFrame.juggler.delayCall(moveOver,_loc3_,param1);
      }
      
      private function moveOver(param1:GameObject) : void
      {
         var _loc2_:ManEntity = param1.getComponent(ManEntity) as ManEntity;
         param1.visible = false;
         param1.Destroy();
         this.ToAttack("skill1");
      }
      
      override public function Awake() : void
      {
         this._curTime = GameFrame.time;
         this._sons = [];
         super.Awake();
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         super.toAttack(param1,param2);
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         super.OnSummon(param1);
         this._sons.push(param1);
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         if(this.CurrentState == "skill1")
         {
            this.SetAttackCountToDead(1);
         }
         super.onAnimationPlayCompleteAfter();
      }
   }
}

