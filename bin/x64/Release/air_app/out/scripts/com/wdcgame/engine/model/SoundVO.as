package com.wdcgame.engine.model
{
   import com.wdcgame.utils.VoBasic;
   
   public class SoundVO extends VoBasic
   {
      
      public var attack:Vector.<Class> = new Vector.<Class>();
      
      public var dead:Vector.<Class> = new Vector.<Class>();
      
      public function SoundVO()
      {
         super();
      }
   }
}

