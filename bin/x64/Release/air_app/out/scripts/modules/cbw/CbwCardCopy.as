package modules.cbw
{
   public class CbwCardCopy extends CbwCard
   {
      
      public function CbwCardCopy(param1:Class, param2:Object)
      {
         super(param1,param2);
      }
      
      override public function Destroy() : void
      {
         if(mc)
         {
            mc["kuan"] = null;
         }
         super.Destroy();
      }
   }
}

