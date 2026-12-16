package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E970171 extends MonsterEntity
   {
      
      private var _targets:Array;
      
      private var _targetInd:int;
      
      private var skill4_5s:Array = [];
      
      public function E970171(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc3_:Vector.<UserVOBase> = undefined;
         var _loc7_:int = 0;
         var _loc6_:GameObject = null;
         var _loc4_:ManEntity = null;
         var _loc5_:int = 0;
         if(param1 == "skill4")
         {
            this._targets = [];
            this.skill4_5s = [];
            _loc3_ = GameFrame.battleModelManager.levelInfo.users;
            _loc7_ = 0;
            while(_loc7_ < _loc3_.length)
            {
               if(_loc3_[_loc7_])
               {
                  if(_loc3_[_loc7_].isDie == false)
                  {
                     _loc6_ = GameFrame.battleModelManager.getEntityByUserVo(_loc3_[_loc7_]);
                     if(_loc6_)
                     {
                        _loc4_ = _loc6_.getComponent(ManEntity) as ManEntity;
                        if(_loc4_ && !_loc4_.deleted)
                        {
                           this._targets.push(_loc6_);
                        }
                     }
                  }
               }
               _loc7_++;
            }
            this._targetInd = 0;
         }
         super.toAttack(param1,param2);
         if(param1 == "skill4")
         {
            _loc5_ = 1;
            while(_loc5_ < this._targets.length)
            {
               this.RelaseSkill(param2,this.GetPosition(),this.GetDirection());
               _loc5_++;
            }
         }
      }
      
      override public function RelaseSkill(param1:SkillConfigVO, param2:Vector2D, param3:Vector2D) : void
      {
         super.RelaseSkill(param1,param2,param3);
         this._targetInd++;
      }
      
      override protected function before_releaseSkillParam(param1:SkillParam) : void
      {
         super.before_releaseSkillParam(param1);
         if(CurrentState == "skill4")
         {
            param1.otherdata = {"target":this._targets[this._targetInd]};
         }
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc5_:Object = null;
         var _loc6_:Vector2D = null;
         var _loc4_:Vector2D = null;
         super.OnCreateSkill(param1,param2,param3);
         if(param3.shootAssetLink == "skill4_5" || param3.shootAssetLink == "skill4_6")
         {
            _loc5_ = param3.otherdata || {};
            if(_loc5_.target)
            {
               _loc6_ = GameObject(_loc5_.target).Position;
               _loc4_ = param1.Position;
               _loc4_.y = 680;
               _loc4_.x = _loc6_.x;
               param1.setPosition(_loc4_);
            }
            this.skill4_5s.push([param1,_loc5_.target]);
         }
      }
   }
}

