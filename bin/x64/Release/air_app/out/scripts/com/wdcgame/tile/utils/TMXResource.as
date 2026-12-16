package com.wdcgame.tile.utils
{
   import flash.display.BitmapData;
   import flash.display.LoaderInfo;
   import flash.utils.Dictionary;
   
   public class TMXResource
   {
      
      private var _tileBds:Dictionary = new Dictionary();
      
      private var _imgs:Dictionary = new Dictionary();
      
      private var _tmx:XML;
      
      private var loaderInfo:LoaderInfo;
      
      public function TMXResource(param1:XML)
      {
         super();
         this._tmx = param1;
      }
      
      public function AddResBySwf(param1:LoaderInfo) : void
      {
         this.loaderInfo = param1;
      }
      
      public function AddImage(param1:String, param2:BitmapData) : void
      {
         _imgs[param1] = param2;
      }
      
      public function GetResClass(param1:String) : Class
      {
         return loaderInfo.applicationDomain.getDefinition(param1) as Class;
      }
      
      public function AddTileBitmapData(param1:String, param2:BitmapData) : void
      {
         _tileBds[param1] = param2;
      }
      
      public function getTileBdByName(param1:String) : BitmapData
      {
         var _loc2_:Class = null;
         if(loaderInfo)
         {
            if(!_imgs[param1])
            {
               _loc2_ = GetResClass(param1);
               _tileBds[param1] = new _loc2_();
            }
         }
         return _tileBds[param1];
      }
      
      public function getImageByName(param1:String, param2:String) : Object
      {
         var _loc3_:Class = null;
         var _loc4_:String = param1;
         if(!_imgs[_loc4_])
         {
            if(loaderInfo)
            {
               try
               {
                  _loc3_ = GetResClass(param1);
                  _imgs[param1] = _loc3_;
               }
               catch(error:Error)
               {
                  try
                  {
                     _loc3_ = GetResClass(param2);
                     _imgs[param2] = _loc3_;
                     _loc4_ = param2;
                  }
                  catch(error:Error)
                  {
                  }
               }
            }
         }
         return _imgs[_loc4_];
      }
      
      public function get tmx() : XML
      {
         return _tmx;
      }
      
      public function destroy() : void
      {
         loaderInfo = null;
         _tmx = null;
         _tileBds = null;
         for(var _loc1_:String in _imgs)
         {
            _imgs[_loc1_] = null;
            delete _imgs[_loc1_];
         }
         _imgs = null;
      }
   }
}

