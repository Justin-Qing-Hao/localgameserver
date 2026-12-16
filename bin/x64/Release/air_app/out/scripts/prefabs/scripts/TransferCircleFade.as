package prefabs.scripts
{
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import models.vo.UserVO;
   import prefabs.scripts.roles.Ts;
   import viewers.container.BattleMapBase;
   
   public class TransferCircleFade extends ComponentBase
   {
      
      private var _entered:Boolean;
      
      private var mc2:MovieClip;
      
      private var screen:int;
      
      private var _checkGa:GameObject;
      
      private var obj:ObjectVO;
      
      private var toPosition:Vector2D;
      
      private var fadeTime:Number;
      
      private var player:GameObject;
      
      private var callBack:Function;
      
      public function TransferCircleFade(param1:Function)
      {
         super();
         this.callBack = param1;
      }
      
      public function ToPosition(param1:Vector2D, param2:GameObject, param3:Number) : void
      {
         var _loc6_:Ts = null;
         this.player = param2;
         this.fadeTime = param3;
         this.toPosition = param1;
         var _loc8_:String = GameFrame.battleModelManager.levelInfo.Config.mapURL;
         _loc8_ = AssetsURL.getMapURL(_loc8_) + ".swf";
         var _loc9_:AssetItem = AssetManager.getIns().getAsset(_loc8_);
         var _loc10_:Class = _loc9_.getClass("mask1") as Class;
         var _loc11_:Class = _loc9_.getClass("mask2") as Class;
         var _loc7_:MovieClip = new _loc10_();
         mc2 = new _loc11_();
         BattleMapBase.Ins.parent.addChild(_loc7_);
         BattleMapBase.Ins.parent.addChild(mc2);
         _loc7_.x = mc2.x = 940 / 2;
         _loc7_.y = mc2.y = 590 / 2;
         _loc7_.scaleX = _loc7_.scaleY = mc2.scaleX = mc2.scaleY = 12;
         BattleMapBase.Ins.mask = _loc7_;
         var _loc5_:Tween = new Tween(_loc7_,this.fadeTime);
         _loc5_.scaleToX(0);
         _loc5_.scaleToY(0);
         GameFrame.juggler.add(_loc5_);
         _loc5_.onComplete = onTweenFadeOutComplete;
         var _loc4_:Tween = new Tween(mc2,1);
         _loc4_.scaleToX(0);
         _loc4_.scaleToY(0);
         GameFrame.juggler.add(_loc4_);
         if(param2)
         {
            _loc6_ = param2.getComponent(Ts) as Ts;
            if(_loc6_)
            {
               _loc6_.OnNextScreen();
            }
            param2.canOperate = false;
         }
      }
      
      private function onTweenFadeOutComplete(param1:*) : void
      {
         var _loc3_:Tween = new Tween(param1,1);
         _loc3_.scaleToX(12);
         _loc3_.scaleToY(12);
         GameFrame.juggler.add(_loc3_);
         _loc3_.onComplete = onTweenFadeInComplete;
         var _loc2_:Tween = new Tween(mc2,this.fadeTime);
         _loc2_.scaleToX(12);
         _loc2_.scaleToY(12);
         GameFrame.juggler.add(_loc2_);
         transfer(this.toPosition);
      }
      
      private function onTweenFadeInComplete(param1:DisplayObject) : void
      {
         if(param1 && param1.parent && param1.parent.contains(param1))
         {
            param1.parent.removeChild(param1);
         }
         if(mc2 && mc2.parent && mc2.parent.contains(mc2))
         {
            mc2.parent.removeChild(mc2);
         }
         BattleMapBase.Ins.mask = null;
         if(this.player)
         {
            this.player.canOperate = true;
         }
         this.callBack && this.callBack();
      }
      
      private function transfer(param1:Vector2D) : void
      {
         var _loc5_:CharEntity = null;
         var _loc7_:UserVO = null;
         var _loc6_:Vector.<GameObject> = undefined;
         var _loc3_:GameObject = null;
         var _loc4_:MagicWeaponEntity = null;
         var _loc2_:FairyEntity = null;
         if(this.player)
         {
            player.setPosition(param1.clone());
            _loc5_ = player.getComponent(CharEntity) as CharEntity;
            _loc7_ = _loc5_.userVo as UserVO;
            _loc6_ = GameObject.FindGameObjectsWithTag("magicWeapon");
            for each(_loc3_ in _loc6_)
            {
               if(_loc3_.name == "MagicWeapon_" + _loc7_.userId + "_" + _loc7_.ps)
               {
                  _loc4_ = _loc3_.getComponent(MagicWeaponEntity) as MagicWeaponEntity;
                  if(_loc4_)
                  {
                     GameFrame.battleModelManager.clearMeHatredEntity(_loc3_);
                     _loc4_.setNewPos(param1.x,param1.y);
                  }
                  break;
               }
            }
            _loc6_ = GameObject.FindGameObjectsWithTag("fairy");
            for each(_loc3_ in _loc6_)
            {
               if(_loc3_.name == "fairy_" + _loc7_.userId + "_" + _loc7_.ps)
               {
                  _loc2_ = _loc3_.getComponent(FairyEntity) as FairyEntity;
                  if(_loc2_)
                  {
                     GameFrame.battleModelManager.clearMeHatredEntity(_loc3_);
                     _loc2_.setNewPos(param1.x,param1.y);
                  }
                  break;
               }
            }
         }
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         if(this.mc2)
         {
            if(this.mc2.parent && this.mc2.parent.contains(this.mc2))
            {
               this.mc2.parent.removeChild(this.mc2);
            }
            this.mc2 = null;
         }
      }
   }
}

