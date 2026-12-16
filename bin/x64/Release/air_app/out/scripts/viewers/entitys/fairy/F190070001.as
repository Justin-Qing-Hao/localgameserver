package viewers.entitys.fairy
{
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import prefabs.scripts.FairyEntity;
   import prefabs.scripts.ManEntity;
   
   public class F190070001 extends FairyEntity
   {
      
      private var _flyto:Vector2D;
      
      private var _skp:SkillParam;
      
      private var _startRelease:Boolean;
      
      public function F190070001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function startToAttack(param1:SkillConfigVO) : void
      {
         var _loc5_:Vector2D = null;
         var _loc4_:ManEntity = null;
         var _loc3_:Rectangle = null;
         var _loc2_:Vector.<IAIUnit> = this.GetManInAttackRangeView("skill2");
         if(param1.actionName == "skill2" && _loc2_.length > 0)
         {
            if(!this._flyto)
            {
               _loc5_ = _loc2_[0].GetPosition().clone();
               _loc4_ = _loc2_[0] as ManEntity;
               if(_loc4_ && _loc4_.getBodyRec())
               {
                  _loc3_ = _loc4_.getBodyRec();
                  if(!_skp)
                  {
                     _skp = SkillProxy.BuildSKillParam(param1)[0];
                  }
                  _loc5_.y += _loc3_.y;
                  _loc5_.y += _loc3_.height / 3;
                  _loc5_.y -= _skp.y;
                  _loc5_.x += this.GetDirection().x * -100;
               }
               else
               {
                  _loc5_.y -= 50;
               }
               this._flyto = _loc5_;
            }
            if(!this._startRelease)
            {
               flyto(_loc5_);
               return;
            }
         }
         super.startToAttack(param1);
      }
      
      private function flyto(param1:Vector2D) : void
      {
         var _loc2_:Vector2D = param1.subtract(this.GetPosition());
         if(_loc2_.x > 0)
         {
            this.SetDirection(Vector2D.right);
         }
         else
         {
            this.SetDirection(Vector2D.left);
         }
      }
      
      override public function GetWalkSpeed() : Number
      {
         return 0;
      }
      
      override protected function Follow() : void
      {
         super.Follow();
         if(this.isInAttacking)
         {
            this._followFlyAI = null;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:Vector2D = null;
         var _loc2_:Vector2D = null;
         if(this._flyto)
         {
            _loc3_ = this._flyto.subtract(this.GetPosition());
            _loc2_ = Vector2D.getV2(int(_loc3_.x) / 0.1,int(_loc3_.y) / 0.1);
            _loc2_.x = int(_loc2_.x);
            _loc2_.y = int(_loc2_.y);
            if(_loc2_.length == 0)
            {
               if(this._followFlyAI)
               {
                  this._followFlyAI.ResetPos(this.GetPosition().clone());
               }
               this._startRelease = true;
               this._flyto = null;
            }
            this.ClearOtherVelocity();
            this.AddOtherVelocity(_loc2_);
            this.calVelocity();
            _loc2_.dispose();
            return;
         }
         super.doInAdvance(param1);
      }
   }
}

