package modules
{
   import modules.basic.BasicViewModule;
   
   public class BasicModule extends BasicViewModule
   {
      
      protected var initData:Object;
      
      public function BasicModule()
      {
         super();
      }
      
      public function setInitData(param1:Object) : void
      {
         initData = param1;
      }
   }
}

