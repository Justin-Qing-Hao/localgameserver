package prefabs
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.tile.model.ObjectVO;
   import dragonBones.Armature;
   import dragonBones.factories.NativeFactory;
   import models.managers.DragonBoneManager;
   import prefabs.scripts.StatueEntity;
   
   public class Statue
   {
      
      private var objectVo:ObjectVO;
      
      private var _gameObject:GameObject;
      
      private var _resvo:ResourceVO;
      
      private var url:String;
      
      public function Statue(param1:ObjectVO)
      {
         super();
         this.objectVo = param1;
         _gameObject = new GameObject();
         _gameObject.name = param1.name;
         _gameObject.addComponent(new StatueEntity());
         _gameObject.start();
         _gameObject.setPosition(param1.getCenter());
         var _loc2_:int = 1;
         if(param1.properties.hasOwnProperty("direction"))
         {
            _loc2_ = int(param1.properties.direction);
         }
         _gameObject.scaleX = _loc2_;
         if(GameFrame.scene && param1.layer == null)
         {
            GameFrame.scene.addChild(_gameObject);
         }
         loadAsset();
      }
      
      public function get gameObject() : GameObject
      {
         return _gameObject;
      }
      
      private function loadAsset() : void
      {
         var _loc1_:int = 0;
         var _loc2_:ManConfigVO = null;
         if(objectVo.properties.hasOwnProperty("manId"))
         {
            _loc1_ = int(objectVo.properties.manId);
            if(_loc1_ > 0)
            {
               _loc2_ = ManModelManager.getIns().getManById(_loc1_,false);
               _resvo = ResourceManager.getIns().getResourceByID(_loc2_.resourceId);
               url = _resvo.getManNormalURL();
            }
         }
         if(url)
         {
            AssetManager.getIns().loadAsset(url,"bytes",onloadAssetComplete);
         }
      }
      
      protected function onloadAssetComplete(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:int = 11;
         if(_resvo)
         {
            _loc2_ = _resvo.resourceType;
         }
         ManResourceManager.getIns().BuildManResourceVOByLoad(_loc3_.url,_loc3_.data,_loc2_,onReady);
      }
      
      protected function onReady(param1:ManResourceVO) : void
      {
         param1;
         var _loc4_:DragonBoneAnimator = new DragonBoneAnimator();
         var _loc2_:NativeFactory = param1.dragonFactory;
         var _loc3_:Armature = _loc2_.buildArmature("res");
         if(!_loc3_)
         {
            throw new NullError(url + "没有骨架res");
         }
         DragonBoneAnimator(_loc4_).addArmature(_loc3_);
         DragonBoneManager.getIns().addOtherArmature(_loc3_);
         _loc4_.Play("idle");
         gameObject.addComponent(_loc4_);
      }
      
      private function destroy() : void
      {
      }
   }
}

