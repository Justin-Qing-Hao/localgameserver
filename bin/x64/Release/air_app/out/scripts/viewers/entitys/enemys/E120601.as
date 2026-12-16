package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E120601 extends MonsterEntity
   {
      
      private var _enterGas:Array = [];
      
      public function E120601(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
      }
      
      public function TOAttack() : void
      {
         ClearCurrentAI();
         if(_stiffTimer)
         {
            onStiffComplete();
         }
         CanAI = true;
         _isInStiff = false;
         PauseCurrentAI();
         updateManDir();
         ToAttack("skill5");
      }
   }
}

