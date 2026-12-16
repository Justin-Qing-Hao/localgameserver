package viewers.component
{
   public class MpNumber extends BleedNumber
   {
      
      private var reN:int;
      
      public function MpNumber(param1:Number, param2:int)
      {
         this.reN = param2;
         super(param1);
      }
      
      override protected function initAsset(param1:String) : void
      {
         param1 = "mpNumberAdd";
         if(this.reN < 0)
         {
            param1 = "mpNumbersubtract";
         }
         super.initAsset(param1);
      }
   }
}

