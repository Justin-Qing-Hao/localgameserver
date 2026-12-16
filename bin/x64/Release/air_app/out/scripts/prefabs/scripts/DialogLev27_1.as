package prefabs.scripts
{
   public class DialogLev27_1 extends PlayMovie
   {
      
      public function DialogLev27_1()
      {
         super();
      }
      
      override public function TriggerInPlay(param1:Object) : void
      {
         super.TriggerIn(param1);
         this.Play("skill1");
      }
   }
}

