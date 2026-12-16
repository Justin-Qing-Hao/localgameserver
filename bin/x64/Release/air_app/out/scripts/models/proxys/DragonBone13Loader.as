package models.proxys
{
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import models.managers.DragonBoneManager;
   
   public class DragonBone13Loader
   {
      
      private var cb:Function;
      
      private var url:String;
      
      public function DragonBone13Loader(param1:String, param2:Function)
      {
         super();
         this.url = param1;
         this.cb = param2;
         var _loc4_:String = param1 + "_texture.png";
         var _loc5_:String = param1 + "_texture.json";
         var _loc3_:String = param1 + "_skeleton.json";
         var _loc6_:AssetItem = AssetManager.getIns().getAsset(_loc4_);
         var _loc7_:AssetItem = AssetManager.getIns().getAsset(_loc5_);
         var _loc8_:AssetItem = AssetManager.getIns().getAsset(_loc3_);
         if(_loc6_ && _loc6_.isReady && _loc7_ && _loc7_.isReady && _loc8_ && _loc8_.isReady)
         {
            this.onAllAssetLoadComplete(_loc6_,_loc7_,_loc8_);
         }
         else
         {
            AssetManager.getIns().loadAsset(_loc4_,"pic",onBuffEffectLoadComplete1);
         }
      }
      
      private function onBuffEffectLoadComplete1(... rest) : void
      {
         var item2:AssetItem;
         var item3:AssetItem;
         var url1:String;
         var args:Array = rest;
         var ass:AssetManager = AssetManager.getIns();
         var item:AssetItem = args[0];
         var self:DragonBone13Loader = this;
         AssetManager.getIns().addBattle(item);
         url1 = url + "_texture.json";
         ass.loadAsset(url1,"bytes",function(... rest):void
         {
            var args2:Array = rest;
            var url2:String = url + "_skeleton.json";
            item2 = args2[0];
            AssetManager.getIns().addBattle(item2);
            ass.loadAsset(url2,"bytes",function(... rest):void
            {
               item3 = rest[0];
               AssetManager.getIns().addBattle(item3);
               self.onAllAssetLoadComplete(item,item2,item3);
            },null,0,0,url);
         },null,0,0,url);
      }
      
      private function onAllAssetLoadComplete(param1:AssetItem, param2:AssetItem, param3:AssetItem) : void
      {
         if(!param1.isReady || !param2.isReady || !param3.isReady)
         {
            return;
         }
         DragonBoneManager.getIns().build13(this.url,param1.bitmap.bitmapData,param2.data.toString(),param3.data.toString());
         this.cb && this.cb();
      }
   }
}

