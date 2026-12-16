package dragonBones.objects
{
   public class Timeline
   {
      
      public var duration:int;
      
      public var scale:Number;
      
      public var frameList:Vector.<Frame>;
      
      public function Timeline()
      {
         super();
         frameList = new Vector.<Frame>();
         duration = 0;
         scale = 1;
      }
      
      public function dispose() : void
      {
         var _loc1_:int = int(frameList.length);
         while(_loc1_--)
         {
            frameList[_loc1_].dispose();
         }
         frameList.length = 0;
         frameList = null;
      }
      
      public function addFrame(param1:Frame) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         if(frameList.indexOf(param1) < 0)
         {
            frameList[frameList.length] = param1;
            return;
         }
         throw new ArgumentError();
      }
   }
}

