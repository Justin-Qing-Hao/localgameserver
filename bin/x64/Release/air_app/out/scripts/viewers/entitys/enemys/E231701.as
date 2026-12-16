package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.MonsterEntity;
   
   public class E231701 extends MonsterEntity
   {
      
      public function E231701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
      }
      
      override protected function onCalTargetPosition(param1:Vector2D) : void
      {
         super.onCalTargetPosition(param1);
      }
   }
}

