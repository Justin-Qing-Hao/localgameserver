package dragonBones.objects
{
   public final class AnimationData extends Timeline
   {
      
      public var name:String;
      
      public var frameRate:uint;
      
      public var fadeTime:Number;
      
      public var playTimes:int;
      
      public var tweenEasing:Number;
      
      public var autoTween:Boolean;
      
      public var lastFrameDuration:int;
      
      public var hideTimelineNameMap:Vector.<String>;
      
      public var hideSlotTimelineNameMap:Vector.<String>;
      
      public var timelineList:Vector.<TransformTimeline>;
      
      public var slotTimelineList:Vector.<SlotTimeline>;
      
      public function AnimationData()
      {
         super();
         fadeTime = 0;
         playTimes = 0;
         autoTween = true;
         tweenEasing = NaN;
         hideTimelineNameMap = new Vector.<String>();
         hideTimelineNameMap.fixed = true;
         hideSlotTimelineNameMap = new Vector.<String>();
         hideSlotTimelineNameMap.fixed = true;
         timelineList = new Vector.<TransformTimeline>();
         timelineList.fixed = true;
         slotTimelineList = new Vector.<SlotTimeline>();
         slotTimelineList.fixed = true;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         hideTimelineNameMap.fixed = false;
         hideTimelineNameMap.length = 0;
         hideTimelineNameMap = null;
         timelineList.fixed = false;
         for each(var _loc2_:TransformTimeline in timelineList)
         {
            _loc2_.dispose();
         }
         timelineList.fixed = false;
         timelineList.length = 0;
         timelineList = null;
         slotTimelineList.fixed = false;
         for each(var _loc1_:SlotTimeline in slotTimelineList)
         {
            _loc1_.dispose();
         }
         slotTimelineList.fixed = false;
         slotTimelineList.length = 0;
         slotTimelineList = null;
      }
      
      public function getTimeline(param1:String) : TransformTimeline
      {
         var _loc2_:int = int(timelineList.length);
         while(_loc2_--)
         {
            if(timelineList[_loc2_].name == param1)
            {
               return timelineList[_loc2_];
            }
         }
         return null;
      }
      
      public function addTimeline(param1:TransformTimeline) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         if(timelineList.indexOf(param1) < 0)
         {
            timelineList.fixed = false;
            timelineList[timelineList.length] = param1;
            timelineList.fixed = true;
         }
      }
      
      public function getSlotTimeline(param1:String) : SlotTimeline
      {
         var _loc2_:int = int(slotTimelineList.length);
         while(_loc2_--)
         {
            if(slotTimelineList[_loc2_].name == param1)
            {
               return slotTimelineList[_loc2_];
            }
         }
         return null;
      }
      
      public function addSlotTimeline(param1:SlotTimeline) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         if(slotTimelineList.indexOf(param1) < 0)
         {
            slotTimelineList.fixed = false;
            slotTimelineList[slotTimelineList.length] = param1;
            slotTimelineList.fixed = true;
         }
      }
   }
}

