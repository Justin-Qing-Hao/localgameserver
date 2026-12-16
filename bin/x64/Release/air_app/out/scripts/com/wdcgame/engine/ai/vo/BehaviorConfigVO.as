package com.wdcgame.engine.ai.vo
{
   import com.wdcgame.utils.VoBasic;
   
   public class BehaviorConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:String;
      
      public var value:Vector.<Number>;
      
      public var priority:int;
      
      public var des:String;
      
      public var canBreak:Boolean;
      
      public var stopOut:int;
      
      public var rule:int;
      
      public function BehaviorConfigVO()
      {
         super();
      }
   }
}

