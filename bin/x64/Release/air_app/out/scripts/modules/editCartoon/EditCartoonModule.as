package modules.editCartoon
{
   import modules.BasicModule;
   import modules.utils.TipEvent;
   
   public class EditCartoonModule extends BasicModule
   {
      
      private var tipEvent:TipEvent;
      
      public function EditCartoonModule()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      override public function dispose() : void
      {
         tipEvent.dispose();
         tipEvent = null;
         super.dispose();
      }
   }
}

