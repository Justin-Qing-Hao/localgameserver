package com.wdcgame.net
{
   import com.wdcgame.engine.model.GameEvent;
   import flash.display.Loader;
   import flash.display.LoaderInfo;
   import flash.events.Event;
   import flash.utils.ByteArray;
   
   public class ParamLoader extends Loader
   {
      
      private var data:Object;
      
      private var pngb:ByteArray;
      
      public function ParamLoader(param1:Object)
      {
         super();
         this.data = param1;
         this.contentLoaderInfo.addEventListener("complete",onc);
      }
      
      protected function onc(param1:Event) : void
      {
         if(this.data)
         {
            this.data.content = LoaderInfo(param1.currentTarget).content;
         }
         dispatchEvent(new GameEvent("complete",data));
         this.unload();
         this.pngb.clear();
         this.pngb = null;
      }
      
      public function StartLoad(param1:ByteArray) : void
      {
         this.pngb = param1;
         this.loadBytes(param1);
      }
   }
}

