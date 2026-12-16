package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E220301 extends MonsterEntity
   {
      
      private var hasHd:Boolean;
      
      public function E220301(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(!hasHd && this.buff_huDuns && this.buff_huDuns.length > 0)
         {
            hasHd = true;
         }
         if(hasHd && this.buff_huDuns.length < 1)
         {
            hasHd = false;
            if(CurrentState == "skill2")
            {
               this.ToIdle();
            }
         }
      }
   }
}

