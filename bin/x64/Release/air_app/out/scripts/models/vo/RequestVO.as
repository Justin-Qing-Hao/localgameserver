package models.vo
{
   import localfix.LocalActivityUI;
   
   public class RequestVO
   {
      
      public var route:String;
      
      public var param:Object;
      
      public var callBackFunc:Function;
      
      public var alwaycallBackFunc:Function;
      
      public var isErrorBack:Boolean = true;
      
      public var loading:Boolean;
      
      public function RequestVO(param1:String, param2:Object, param3:Function = null, param4:Function = null)
      {
         super();
         route = param1;
         this.param = param2;
         this.callBackFunc = param3;
         this.alwaycallBackFunc = param4;
         LocalActivityUI.decorateRequest(this);
      }
   }
}

