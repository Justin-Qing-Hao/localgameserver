package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.MonsterEntity;
   
   public class E960102 extends MonsterEntity
   {
      
      public function E960102(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function GoToDie() : void
      {
         var _loc5_:Vector2D = null;
         var _loc2_:RigidBody = null;
         var _loc1_:Number = NaN;
         var _loc3_:GameObject = null;
         var _loc4_:AxeDropEntity = null;
         super.GoToDie();
         if(this.userVo.hp <= 0)
         {
            _loc5_ = gameObject.Position.clone();
            _loc5_.y = _loc5_.y - 10;
            _loc2_ = new RigidBody("dy",_loc5_);
            _loc1_ = 104;
            _loc2_.addCircleCollider(_loc1_,0,0);
            _loc2_.collisionGroup = 256;
            _loc2_.collisionMask = 256;
            _loc3_ = new GameObject();
            _loc3_.zSort = 500;
            _loc3_.addComponent(_loc2_);
            _loc4_ = new AxeDropEntity(this.userVo.charId);
            _loc3_.addComponent(_loc4_);
            _loc3_.addComponent(this._animator);
            _loc3_.Awake();
            GameFrame.scene.addChild(_loc3_);
            _loc3_.start();
         }
      }
   }
}

