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
   import prefabs.scripts.roles.Ts;
   import viewers.container.BattleMapBase;
   
   public class TransferCircleFadeToScreenEntity extends ComponentBase
   {
      
      private var _entered:Boolean;
      
      private var mc2:MovieClip;
      
      private var screen:int;
      
      private var _checkGa:GameObject;
      
      private var obj:ObjectVO;
      
      private var p1:GameObject;
      
      public var isHasEffect:Boolean = true;
      
      private var cb:Function;
      
      public function TransferCircleFadeToScreenEntity()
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
         var _loc14_:String = null;
         var _loc12_:Array = null;
         var _loc10_:int = 0;
         var _loc8_:GameObject = null;
         var _loc6_:int = 0;
         var _loc11_:GameObject = null;
         if(this._entered)
         {
            return;
         }
         obj = param1.obj as ObjectVO;
         this.p1 = param1.enterGa;
         this._entered = true;
         if(obj.properties.hasOwnProperty("onEnterTriggerNames"))
         {
            _loc14_ = obj.properties["onEnterTriggerNames"];
            _loc12_ = _loc14_.split(";");
            _loc10_ = 0;
            while(_loc10_ < _loc12_.length)
            {
               _loc8_ = GameObject.FindGameObjectByName(_loc12_[_loc10_]);
               if(_loc8_)
               {
                  this._checkGa = _loc8_;
                  _loc8_.TriggerIn(this.gameObject);
               }
               _loc10_++;
            }
         }
         screen = obj.properties.screen;
         var _loc5_:String = GameFrame.battleModelManager.levelInfo.Config.mapURL;
         _loc5_ = AssetsURL.getMapURL(_loc5_) + ".swf";
         var _loc15_:AssetItem = AssetManager.getIns().getAsset(_loc5_);
         var _loc7_:Class = _loc15_.getClass("mask1") as Class;
         var _loc9_:Class = _loc15_.getClass("mask2") as Class;
         var _loc4_:Boolean = Boolean(this.obj.properties.isMoreScreen);
         if(isHasEffect)
         {
         }
         var _loc13_:MovieClip = new _loc7_();
         mc2 = new _loc9_();
         if(isHasEffect)
         {
            BattleMapBase.Ins.parent.addChild(_loc13_);
            BattleMapBase.Ins.parent.addChild(mc2);
         }
         _loc13_.x = mc2.x = 940 / 2;
         _loc13_.y = mc2.y = 590 / 2;
         _loc13_.scaleX = _loc13_.scaleY = mc2.scaleX = mc2.scaleY = 12;
         if(isHasEffect)
         {
            BattleMapBase.Ins.mask = _loc13_;
         }
         var _loc3_:Tween = new Tween(_loc13_,this.obj.properties.fadeTime);
         _loc3_.scaleToX(0);
         _loc3_.scaleToY(0);
         GameFrame.juggler.add(_loc3_);
         _loc3_.onComplete = onTweenFadeOutComplete;
         var _loc2_:Tween = new Tween(mc2,1);
         _loc2_.scaleToX(0);
         _loc2_.scaleToY(0);
         GameFrame.juggler.add(_loc2_);
         var _loc16_:Vector.<UserVOBase> = GameFrame.battleModelManager.levelInfo.users;
         _loc6_ = 0;
         while(_loc6_ < _loc16_.length)
         {
            if(!(!_loc16_[_loc6_] || _loc16_[_loc6_].isNotJoinBattle || _loc16_[_loc6_].isMe == false))
            {
               _loc11_ = GameFrame.battleModelManager.getEntityByUserVo(_loc16_[_loc6_]);
               if(!_loc11_)
               {
               }
            }
            _loc6_++;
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
         transfer();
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
         if(isHasEffect)
         {
            BattleMapBase.Ins.mask = null;
         }
         var _loc3_:Vector.<UserVOBase> = GameFrame.battleModelManager.levelInfo.users;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(!(!_loc3_[_loc4_] || _loc3_[_loc4_].isNotJoinBattle || _loc3_[_loc4_].isMe == false))
            {
               _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(_loc3_[_loc4_]);
               if(!_loc2_)
               {
               }
            }
            _loc4_++;
         }
         this.cb && this.cb();
      }
      
      private function transfer() : void
      {
         var _loc4_:Ts = null;
         var _loc6_:int = 0;
         var _loc1_:Array = this.obj.properties.toScreen.split("|");
         var _loc3_:int = int(_loc1_[0]);
         var _loc2_:Array = _loc1_[1].split(";");
         var _loc7_:Vector2D = new Vector2D(_loc2_[0],_loc2_[1]);
         var _loc5_:ScreenRangeConfigVO = BattleModelManager.getIns().levelInfo.getCurrScreenRangeConfigVO();
         if(p1)
         {
            p1.setPosition(_loc7_);
         }
         if(p1)
         {
            _loc4_ = p1.getComponent(Ts) as Ts;
            if(_loc4_)
            {
               _loc4_.OnNextScreen();
            }
         }
         if(this.isHasEffect)
         {
            _loc6_ = _loc3_ - _loc5_.screen;
            while(_loc6_ > 0)
            {
               BattleMapBase.Ins.GotoNextScreen(1);
               _loc6_--;
            }
         }
      }
      
      public function Transfer(param1:GameObject, param2:Boolean, param3:Function) : void
      {
         this.cb = param3;
         this.isHasEffect = param2;
         var _loc4_:GatewayEntity = this.gameObject.getComponent(GatewayEntity) as GatewayEntity;
         if(_loc4_ && param1)
         {
            _loc4_.enter(param1 as GameObject,false);
         }
      }
   }
}

