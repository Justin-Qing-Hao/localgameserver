package viewers.component
{
   public class BaoDuBleedNumber extends BleedNumber
   {
      
      public function BaoDuBleedNumber(param1:Number)
      {
         super(param1);
         this.mouseEnabled = this.mouseChildren = false;
      }
      
      override protected function initAsset(param1:String) : void
      {
         param1 = "baoDuBleedNumber";
         super.initAsset(param1);
      }
   }
}

