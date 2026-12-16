package viewers.entitys.enemys
{
   import com.wdcgame.engine.ai.actions.FollowNoDirAI;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import flash.geom.Point;
   import prefabs.scripts.MonsterEntity;
   
   public class E401701 extends MonsterEntity
   {
      
      private var followMyMid:int;
      
      private var followGa:GameObject;
      
      private var _fai:FollowNoDirAI;
      
      public function E401701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:Object = this.manConfig.custom;
         if(_loc1_)
         {
            followMyMid = this.manConfig.custom.followMyMid;
         }
         if(!_loc1_)
         {
            _loc1_ = {
               "followMyMid":401711,
               "followMidToAttackBy":{
                  "skill3":"skill1",
                  "skill4":"skill2",
                  "skill5":"skill3"
               }
            };
            this.manConfig.custom = _loc1_;
         }
         followMyMid = this.manConfig.custom.followMyMid;
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc4_:CharEntity = null;
         super.ToAttack(param1,param2);
         for(var _loc3_:String in this.manConfig.custom.followMidToAttackBy)
         {
            _loc4_ = this.followGa.getComponent(CharEntity) as CharEntity;
            if(_loc4_ && CurrentState == _loc3_)
            {
               _loc4_.ToIdle();
               _loc4_.ToAttack(this.manConfig.custom.followMidToAttackBy[_loc3_]);
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:GameObject = null;
         var _loc2_:CharEntity = null;
         super.doInAdvance(param1);
         if(!followGa)
         {
            _loc3_ = GameFrame.battleModelManager.getEntityByCharId(this.followMyMid);
            followGa = _loc3_;
         }
         this.follow(followGa);
         if(!_fai && followGa)
         {
            _loc2_ = this.followGa.getComponent(CharEntity) as CharEntity;
            _fai = new FollowNoDirAI(_loc2_,this.gameObject,new Point(-160,-66),_loc2_.manConfig.walkSpeed);
         }
         if(_fai)
         {
            if(_fai.parent && (_fai.parent.deleted || _fai.parent.isDie))
            {
               _fai.destroy();
               _fai = null;
            }
         }
         if(_fai)
         {
            _fai.advanceTime(param1);
         }
      }
      
      private function follow(param1:GameObject) : void
      {
         if(!param1)
         {
            return;
         }
         param1.setPositionXY(this.GetPosition().x,this.GetPosition().y);
      }
      
      override public function OnDestroy() : void
      {
         if(followGa)
         {
            followGa = null;
         }
         if(_fai)
         {
            _fai.destroy();
            _fai = null;
         }
         super.OnDestroy();
      }
   }
}

