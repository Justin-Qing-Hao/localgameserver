package prefabs.scripts
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   
   public class ManDispEntity extends ManEntity
   {
      
      public function ManDispEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_fashionEff0)
         {
            _fashionEff0.advanceTime(param1);
         }
         if(_fashionEff1)
         {
            _fashionEff1.advanceTime(param1);
         }
      }
      
      override public function ChangeEquipment(param1:Object) : void
      {
         super.ChangeEquipment(param1);
      }
   }
}

