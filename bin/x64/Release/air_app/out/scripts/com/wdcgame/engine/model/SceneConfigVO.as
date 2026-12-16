package com.wdcgame.engine.model
{
   import com.wdcgame.utils.VoBasic;
   
   public class SceneConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var assetName:String;
      
      public var dungeonId:int;
      
      public var outside:int;
      
      public var isAlwaysMultiplayer:Boolean;
      
      public var group:int;
      
      public function SceneConfigVO()
      {
         super();
      }
      
      public function IsWorld() : Boolean
      {
         return id == 2;
      }
   }
}

