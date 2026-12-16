package modules.union.view
{
   import modules.EventMediator;
   import modules.union.model.UnionProxy;
   
   public class UnionBasicMediator extends EventMediator
   {
      
      protected var _proxy:UnionProxy;
      
      public function UnionBasicMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,param2,param3);
      }
      
      protected function get proxy() : UnionProxy
      {
         if(_proxy == null)
         {
            _proxy = facade.retrieveProxy("UnionProxy") as UnionProxy;
         }
         return _proxy;
      }
   }
}

