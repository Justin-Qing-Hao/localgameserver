package modules.utils.time
{
   public interface ITime
   {
      
      function start() : void;
      
      function set time(param1:uint) : void;
      
      function get time() : uint;
      
      function set name(param1:String) : void;
      
      function get name() : String;
      
      function set showNum(param1:uint) : void;
      
      function get showNum() : uint;
      
      function get interval() : uint;
      
      function set interval(param1:uint) : void;
      
      function setTimeStart(param1:uint) : void;
      
      function setBackFunction(param1:Function) : void;
      
      function dispose() : void;
   }
}

