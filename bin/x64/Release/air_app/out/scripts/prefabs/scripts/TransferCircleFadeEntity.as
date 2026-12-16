package prefabs.scripts
{
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import viewers.container.BattleMapBase;
   
   public class TransferCircleFadeEntity extends ComponentBase
   {
      
      private var _entered:Boolean;
      
      private var mc2:MovieClip;
      
      private var screen:int;
      
      private var _checkGa:GameObject;
      
      private var obj:ObjectVO;
      
      public function TransferCircleFadeEntity()
      {
         super();
      }
      
      override public function SendMessage(param1:String, param2:Object) : void
      {
         super.SendMessage(param1,param2);
         if(param1 == "enter")
         {
            this.enter(param2);
         }
      }
      
      private function enter(param1:Object) : void
      {
         var _loc13_:String = null;
         var _loc11_:Array = null;
         var _loc9_:int = 0;
         var _loc7_:GameObject = null;
         var _loc5_:int = 0;
         var _loc10_:GameObject = null;
         if(this._entered)
         {
            return;
         }
         obj = param1 as ObjectVO;
         this._entered = true;
         if(obj.properties.hasOwnProperty("onEnterTriggerNames"))
         {
            _loc13_ = obj.properties["onEnterTriggerNames"];
            _loc11_ = _loc13_.split(";");
            _loc9_ = 0;
            while(_loc9_ < _loc11_.length)
            {
               _loc7_ = GameObject.FindGameObjectByName(_loc11_[_loc9_]);
               if(_loc7_)
               {
                  this._checkGa = _loc7_;
                  _loc7_.TriggerIn(this.gameObject);
               }
               _loc9_++;
            }
         }
         screen = obj.properties.screen;
         var _loc4_:String = GameFrame.battleModelManager.levelInfo.Config.mapURL;
         _loc4_ = AssetsURL.getMapURL(_loc4_) + ".swf";
         var _loc14_:AssetItem = AssetManager.getIns().getAsset(_loc4_);
         var _loc6_:Class = _loc14_.getClass("mask1") as Class;
         var _loc8_:Class = _loc14_.getClass("mask2") as Class;
         var _loc12_:MovieClip = new _loc6_();
         mc2 = new _loc8_();
         BattleMapBase.Ins.parent.addChild(_loc12_);
         BattleMapBase.Ins.parent.addChild(mc2);
         _loc12_.x = mc2.x = 940 / 2;
         _loc12_.y = mc2.y = 590 / 2;
         _loc12_.scaleX = _loc12_.scaleY = mc2.scaleX = mc2.scaleY = 12;
         BattleMapBase.Ins.mask = _loc12_;
         var _loc3_:Tween = new Tween(_loc12_,this.obj.properties.fadeTime);
         _loc3_.scaleToX(0);
         _loc3_.scaleToY(0);
         GameFrame.juggler.add(_loc3_);
         _loc3_.onComplete = onTweenFadeOutComplete;
         var _loc2_:Tween = new Tween(mc2,1);
         _loc2_.scaleToX(0);
         _loc2_.scaleToY(0);
         GameFrame.juggler.add(_loc2_);
         var _loc15_:Vector.<UserVOBase> = GameFrame.battleModelManager.levelInfo.users;
         _loc5_ = 0;
         while(_loc5_ < _loc15_.length)
         {
            if(!(_loc15_[_loc5_] || _loc15_[_loc5_].isNotJoinBattle))
            {
               _loc10_ = GameFrame.battleModelManager.getEntityByUserVo(_loc15_[_loc5_]);
               if(_loc10_)
               {
                  _loc10_.canOperate = false;
               }
            }
            _loc5_++;
         }
      }
      
      private function onTweenFadeOutComplete(param1:*) : void
      {
         var _loc3_:Tween = new Tween(param1,1);
         _loc3_.scaleToX(12);
         _loc3_.scaleToY(12);
         GameFrame.juggler.add(_loc3_);
         _loc3_.onComplete = onTweenFadeInComplete;
         var _loc2_:Tween = new Tween(mc2,this.obj.properties.fadeTime);
         _loc2_.scaleToX(12);
         _loc2_.scaleToY(12);
         GameFrame.juggler.add(_loc2_);
         SimpleTextLog.getIns().log2("isCorrectEnter=" + this.gameObject.objectVo.properties.isCorrectEnter);
         transfer(this.screen);
      }
      
      private function onTweenFadeInComplete(param1:DisplayObject) : void
      {
         var _loc4_:int = 0;
         var _loc2_:GameObject = null;
         if(param1 && param1.parent && param1.parent.contains(param1))
         {
            param1.parent.removeChild(param1);
         }
         if(mc2 && mc2.parent && mc2.parent.contains(mc2))
         {
            mc2.parent.removeChild(mc2);
         }
         BattleMapBase.Ins.mask = null;
         var _loc3_:Vector.<UserVOBase> = GameFrame.battleModelManager.levelInfo.users;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(_loc3_[_loc4_]);
            if(_loc2_)
            {
               _loc2_.canOperate = true;
            }
            _loc4_++;
         }
      }
      
      private function transfer(param1:int) : void
      {
         var _loc6_:GameObject = null;
         var _loc8_:* = null;
         var _loc7_:GameObject = BattleModelManager.getIns().getPlayerByUserId(UserModelManager.getIns().playerUserVo1.userId,1);
         if(UserModelManager.getIns().getCurretPlayerInfo().pMode == 2)
         {
            _loc6_ = BattleModelManager.getIns().getPlayerByUserId(UserModelManager.getIns().playerUserVo2.userId,2);
         }
         var _loc4_:ScreenRangeConfigVO = BattleModelManager.getIns().levelInfo.getCurrScreenRangeConfigVO();
         var _loc5_:ScreenRangeConfigVO = BattleModelManager.getIns().levelInfo.getScreenRangeConfigVOByScreenId(param1);
         var _loc2_:Vector2D = new Vector2D();
         if(_loc7_)
         {
            _loc2_.x = _loc5_.x + _loc5_.width / 2;
            _loc2_.y = _loc7_.Position.y - 20;
         }
         var _loc3_:Vector2D = new Vector2D();
         if(_loc6_)
         {
            _loc3_.x = _loc5_.x + _loc5_.width / 2;
            _loc3_.y = _loc6_.Position.y - 20;
         }
         if(_loc7_)
         {
            _loc7_.setPosition(_loc2_);
         }
         if(_loc6_)
         {
            _loc6_.setPosition(_loc3_);
         }
         var _loc9_:int = _loc5_.screen - _loc4_.screen;
         while(_loc9_ > 0)
         {
            BattleMapBase.Ins.GotoNextScreen();
            _loc9_--;
         }
      }
   }
}

