package viewers.component
{
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import dragonBones.Armature;
   import dragonBones.factories.NativeFactory;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.ByteArray;
   import models.managers.DragonBoneManager;
   import prefabs.scripts.ManEntity;
   
   public class DragonBoneDisplayComponent extends Sprite implements IAnimatable
   {
      
      private var url:String;
      
      private var armature:Armature;
      
      private var callBack:Function;
      
      private var deleted:Boolean;
      
      public var playCompleteDestroy:Boolean;
      
      private var off:Array;
      
      private var followMan:ManEntity;
      
      public function DragonBoneDisplayComponent()
      {
         super();
      }
      
      public function load(param1:String, param2:Function) : void
      {
         this.callBack = param2;
         this.url = param1;
         AssetManager.getIns().loadAsset(param1,"bytes",onBuffEffectLoadComplete1);
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:Point = null;
         if(this.followMan)
         {
            _loc2_ = this.followMan.gameObject.localToGlobal(new Point());
            this.x = _loc2_.x + off[0];
            this.y = _loc2_.y + off[1];
            if(this.followMan.isDie || this.followMan.deleted)
            {
               this.Destroy();
            }
         }
         if(armature && !deleted)
         {
            armature.advanceTime(param1);
            if(this.playCompleteDestroy)
            {
               if(armature.animation.isComplete)
               {
                  this.Destroy();
               }
            }
         }
      }
      
      private function onBuffEffectLoadComplete1(... rest) : void
      {
         var _loc7_:ByteArray = null;
         var _loc2_:ByteArray = null;
         var _loc4_:Object = null;
         var _loc9_:int = 0;
         var _loc10_:BitmapData = null;
         if(this.deleted)
         {
            return;
         }
         var _loc8_:AssetManager = AssetManager.getIns();
         var _loc3_:AssetItem = rest[0];
         AssetManager.getIns().addBattle(_loc3_);
         var _loc5_:NativeFactory = DragonBoneManager.getIns().getFac(this.url);
         if(!_loc5_)
         {
            _loc7_ = _loc3_.data;
            try
            {
               _loc7_.readUnsignedInt();
               _loc2_ = new ByteArray();
               _loc7_.readBytes(_loc2_);
               _loc2_.uncompress("lzma");
               _loc4_ = _loc2_.readObject();
               _loc2_.clear();
            }
            catch(error:Error)
            {
               trace(this.toString());
            }
            _loc9_ = int(_loc4_.fn);
            _loc10_ = new BitmapData(_loc4_.texture_rect.w,_loc4_.texture_rect.h);
            _loc10_.setPixels(new Rectangle(0,0,_loc4_.texture_rect.w,_loc4_.texture_rect.h),_loc4_.texture as ByteArray);
            DragonBoneManager.getIns().build132(this.url,_loc10_,_loc4_.texture_json,_loc4_.skeleton_json,_loc4_.boneData);
         }
         var _loc6_:Armature;
         armature = _loc6_ = DragonBoneManager.getIns().getByUrlAndArmatureName(this.url,"res");
         armature.animation.gotoAndPlay("idle");
         addChild(this.armature.display as Sprite);
         callBack && callBack();
         if(GameFrame.juggler2)
         {
            GameFrame.juggler2.add(this);
         }
      }
      
      public function Destroy() : void
      {
         this.deleted = true;
         if(GameFrame.juggler2)
         {
            GameFrame.juggler2.remove(this);
         }
         if(!armature)
         {
         }
         armature = null;
         this.removeChildren();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
      }
      
      public function followPlayer(param1:ManEntity, param2:Array) : void
      {
         this.off = param2;
         this.followMan = param1;
      }
   }
}

