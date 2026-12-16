package xingdou
{
   public class MazeNode
   {
      
      public static const STATE_CLOSE:String = "close";
      
      public static const STATE_OPEN:String = "open";
      
      public static const STATE_ACTIVE:String = "active";
      
      public static const STATE_PASSED:String = "passed";
      
      public var parents:Vector.<MazeNode> = new Vector.<MazeNode>();
      
      public var nexts:Vector.<MazeNode> = new Vector.<MazeNode>();
      
      public var index:int;
      
      public var nextIndexs:Array;
      
      public var mc:MazeNodeView;
      
      public var rowNum:int;
      
      public var connected:Boolean;
      
      public var event:Object;
      
      public var state:String;
      
      public var hasEnter:Boolean;
      
      public var hasPass:Boolean;
      
      public var posData:Object;
      
      public function MazeNode()
      {
         super();
      }
   }
}

