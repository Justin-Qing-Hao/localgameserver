package modules.freeMaze.view.edit
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   
   public class BasicEdit extends BasicView
   {
      
      public function BasicEdit()
      {
         this.moduleName = "freeMaze";
         super();
      }
      
      protected function getTextField(param1:Number, param2:Number, param3:String = "center") : TextField
      {
         return this.createTextField(param1,param2,1,1,param3,16,16777215,true);
      }
   }
}

