package com.wdcgame.display.components
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.wui.components.Component;
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import xingdou.MazePropVO;
   
   public class MazeStateEffectEntity extends Component
   {
      
      public static const DESTROY:String = "destroy";
      
      public var propVo:MazePropVO;
      
      private var _isIcon:Boolean;
      
      private var _delayDelete:Boolean;
      
      public function MazeStateEffectEntity(param1:Object, param2:Boolean = false)
      {
         super();
         this._isIcon = param2;
         propVo = param1 as MazePropVO;
         if(this._isIcon)
         {
            this.addEventListener("mouseOver",onTips);
         }
         else
         {
            this.mouseChildren = this.mouseEnabled = false;
         }
         loadAsset();
      }
      
      protected function onTips(param1:MouseEvent) : void
      {
         var _loc3_:String = this.propVo.config.text;
         var _loc2_:int = propVo.totalCount;
         _loc3_ = Unify.getReplaces(_loc3_,[_loc2_]) + "\n";
         TipsManager.getIns().showSimple(_loc3_,this);
      }
      
      private function loadAsset() : void
      {
         var _loc2_:String = null;
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourceByID(propVo.config.resourceId);
         var _loc1_:AssetManager = AssetManager.getIns();
         if(this._isIcon)
         {
            _loc2_ = _loc3_.getBuffIcon3Url();
            _loc1_.loadAsset(_loc2_,"pic",onBuffIconLoadComplete);
         }
         else
         {
            _loc2_ = _loc3_.getBuffBattleUrl();
            if(_loc3_.battle == null || _loc3_.battle == "")
            {
               Debug.Log("this._buffvo.config.id=" + this.propVo.config.id);
               return;
            }
            _loc1_.loadAsset(_loc2_,"bytes",onBuffEffectLoadComplete);
         }
      }
      
      protected function onBuffIconLoadComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         _loc2_.bitmap;
         addChild(new Bitmap(_loc2_.bitmap.bitmapData));
      }
      
      protected function onBuffEffectLoadComplete(... rest) : void
      {
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourceByID(propVo.config.resourceId);
         var _loc2_:AssetItem = rest[0];
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
      }
   }
}

