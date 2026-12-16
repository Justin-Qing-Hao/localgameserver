package modules.abasicGame
{
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   import flash.utils.getQualifiedClassName;
   
   public class DisplayObjectPool
   {
      
      private static var instance:DisplayObjectPool;
      
      private var objPoolDict:Dictionary = new Dictionary();
      
      public function DisplayObjectPool()
      {
         super();
      }
      
      public static function getInstance() : DisplayObjectPool
      {
         if(instance == null)
         {
            instance = new DisplayObjectPool();
         }
         return instance;
      }
      
      public function push(param1:Object) : void
      {
         var _loc2_:String = getQualifiedClassName(param1);
         if(param1 == null)
         {
            return;
         }
         if(this.objPoolDict[_loc2_] == null)
         {
            this.objPoolDict[_loc2_] = [];
         }
         this.objPoolDict[_loc2_].push(param1);
      }
      
      public function pop(param1:Object) : Object
      {
         var _loc2_:String = getQualifiedClassName(param1);
         if(this.objPoolDict[_loc2_] != null && this.objPoolDict[_loc2_].length > 0)
         {
            return this.objPoolDict[_loc2_].pop() as Object;
         }
         var _loc4_:Class = getDefinitionByName(_loc2_) as Class;
         return new _loc4_() as Object;
      }
   }
}

