package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E181901 extends MonsterEntity
   {
      
      private var bossGa:GameObject;
      
      private var boss:CharEntity;
      
      private var bossId:int;
      
      public function E181901(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         bossId = 180701;
         if(this.manConfig.custom)
         {
            bossId = this.manConfig.custom.bossId || 180701;
         }
         if(_animator)
         {
            _animator.advanceTime(0.03);
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(!bossGa)
         {
            bossGa = GameFrame.battleModelManager.getEntityByCharId(bossId);
         }
         if(bossGa)
         {
            if(!boss)
            {
               boss = bossGa.getComponent(CharEntity) as CharEntity;
            }
            if(boss && boss.isDie)
            {
               this.isDie = true;
               this.userVo.isDie = true;
            }
            if(this.CurrentState != boss.CurrentState)
            {
               this.SetCurrentState(boss.CurrentState);
            }
            if(this.GetDirection().x != boss.GetDirection().x)
            {
               this.gameObject.SetDirection(bossGa.Direction.clone());
            }
            this.gameObject.setPosition(bossGa.Position.clone());
         }
      }
      
      override public function isWudi() : Boolean
      {
         return true;
      }
   }
}

