package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E180701 extends MonsterEntity
   {
      
      private var monsterId:int;
      
      private var bossGa:GameObject;
      
      private var boss:CharEntity;
      
      public function E180701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._startBuffY = -30;
         if(_animator)
         {
            _animator.advanceTime(0.03);
         }
         monsterId = 181901;
         if(this.manConfig.custom)
         {
            monsterId = this.manConfig.custom.bossId || 181901;
         }
      }
      
      override protected function setCurrentState(param1:String) : void
      {
         super.setCurrentState(param1);
         if(!bossGa)
         {
            bossGa = GameFrame.battleModelManager.getEntityByCharId(monsterId);
         }
         if(bossGa)
         {
            if(!boss)
            {
               boss = bossGa.getComponent(CharEntity) as CharEntity;
            }
         }
         if(boss)
         {
            boss.SetCurrentState(param1);
         }
      }
   }
}

