package viewers.container
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.tile.TMXTileMap;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import models.GameData;
   
   public class BattlemapNew extends Sprite
   {
      
      private var _mapAssetItem:AssetItem;
      
      private var _map:TMXTileMap;
      
      private var mapURL:String = "zhuquejieV1";
      
      private var _nape:Nape;
      
      public function BattlemapNew()
      {
         super();
         var _loc1_:GameFrame = new GameFrame(GameData.stage,one,onKeyDown,onKeyUp);
         _loc1_.start();
         _nape = new Nape(GameData.stage);
         _nape.createDebug();
         loadMap();
      }
      
      private function onKeyUp(param1:KeyboardEvent) : void
      {
      }
      
      private function onKeyDown(param1:KeyboardEvent) : void
      {
      }
      
      private function one(param1:Number) : void
      {
      }
      
      private function loadMap() : void
      {
         var _loc1_:String = AssetsURL.getMapURL("zhuquejieV1.swf");
         _mapAssetItem = AssetManager.getIns().getAsset(_loc1_);
         if(!_mapAssetItem)
         {
            AssetManager.getIns().loadAsset(_loc1_,"swf",onm1);
         }
         else
         {
            createMap();
         }
      }
      
      private function onm1(... rest) : void
      {
         _mapAssetItem = rest[0];
         createMap();
      }
      
      private function createMap() : void
      {
         _map = new TMXTileMap();
         _map.addEventListener("complete",onMapComplete);
         var _loc1_:String = ".tmx";
         var _loc2_:String = AssetsURL.getMapURL(this.mapURL + _loc1_);
         _map.load(_loc2_);
      }
      
      protected function onMapComplete(param1:Event) : void
      {
         Debug.Log("onMapComplete");
         createPlayer();
      }
      
      private function createPlayer() : void
      {
         AssetManager.getIns().loadAsset(AssetsURL.getAssetsUrl("琉璃鸟-2.swf"),"bytes",onew);
         var _loc1_:GameObject = new GameObject();
         var _loc2_:RigidBody = new RigidBody("st",new Vector2D(200,200));
         _loc2_.addBoxCollider(0,0,40,70);
         _loc1_.addComponent(_loc2_);
         addChild(_loc1_.Display);
      }
      
      private function onew(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc2_.url,_loc2_.data,11,null);
      }
   }
}

