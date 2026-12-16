package com.wdcgame.engine.display
{
   import com.wdcgame.engine.nape.utils.BodyEntity;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public class FrameData
   {
      
      public var name:String;
      
      public var frame:int;
      
      public var bounds:Rectangle;
      
      public var totalFrame:int;
      
      public var bd:BitmapData;
      
      public var parent:FrameData;
      
      public var bodyEntity:BodyEntity;
      
      public function FrameData()
      {
         super();
      }
      
      public function destroy() : void
      {
         if(bodyEntity)
         {
            this.bodyEntity.destroy();
         }
         this.parent = null;
         if(this.bd)
         {
            this.bd.dispose();
         }
         this.bd = null;
         this.bodyEntity = null;
      }
   }
}

