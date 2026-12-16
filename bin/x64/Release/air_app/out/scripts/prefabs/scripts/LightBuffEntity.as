package prefabs.scripts
{
   import com.wdcgame.engine.animation.Tween;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import viewers.container.BattleMapBase;
   
   public class LightBuffEntity extends ComponentBase
   {
      
      private var _entered:Boolean;
      
      private var mc:MovieClip;
      
      private var mc2:MovieClip;
      
      private var _offsety:Number;
      
      private var screen:int;
      
      private var _checkGa:GameObject;
      
      private var fadeTime:Number = 1;
      
      private var obj:ObjectVO;
      
      private var chars:Vector.<CharEntity> = new Vector.<CharEntity>();
      
      private var _ww:Number;
      
      public function LightBuffEntity(param1:CharEntity, param2:Number, param3:Number)
      {
         super();
         if(isNaN(param2) || param2 <= 0)
         {
            param2 = 300;
         }
         this._ww = param2;
         if(isNaN(param3))
         {
            param3 = 0;
         }
         this._offsety = param3;
         this.AddPlayer(param1);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.enter(null);
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         BattleMapBase.Ins.parent.removeChild(mc);
         BattleMapBase.Ins.removeChild(mc2);
         BattleMapBase.Ins.mask = null;
      }
      
      public function AddPlayer(param1:CharEntity) : void
      {
         this.chars.push(param1);
      }
      
      public function RemovePlayer(param1:CharEntity) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this.chars.length)
         {
            if(this.chars[_loc2_] == param1)
            {
               this.chars.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
      }
      
      private function enter(param1:Object) : void
      {
         if(this._entered)
         {
            return;
         }
         this._entered = true;
         var _loc6_:Class = ModelManager.getMissionClass("lightmask1") as Class;
         var _loc7_:Class = ModelManager.getMissionClass("lightmask2") as Class;
         mc = new _loc6_();
         mc2 = new _loc7_();
         BattleMapBase.Ins.parent.addChild(mc);
         BattleMapBase.Ins.addChild(mc2);
         var _loc5_:CharEntity = this.chars[0];
         mc.x = mc2.x = _loc5_.GetPosition().x;
         mc.y = mc2.y = _loc5_.GetPosition().y;
         mc.scaleX = mc.scaleY = mc2.scaleX = mc2.scaleY = 12;
         var _loc4_:Number = this._ww / 300 + 0.01;
         BattleMapBase.Ins.mask = mc;
         var _loc3_:Tween = new Tween(mc,1);
         _loc3_.scaleToX(_loc4_);
         _loc3_.scaleToY(_loc4_);
         GameFrame.juggler.add(_loc3_);
         _loc3_.onComplete = onTweenFadeOutComplete;
         var _loc2_:Tween = new Tween(mc2,1);
         _loc2_.scaleToX(_loc4_);
         _loc2_.scaleToY(_loc4_);
         GameFrame.juggler.add(_loc2_);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:CharEntity = null;
         var _loc3_:Point = null;
         var _loc4_:int = 0;
         super.doInAdvance(param1);
         if(this.chars.length > 0)
         {
            _loc2_ = this.chars[0];
            _loc3_ = _loc2_.gameObject.localToGlobal(new Point(0,0));
            _loc3_ = BattleMapBase.Ins.parent.globalToLocal(_loc3_);
            mc.x = _loc3_.x;
            mc.y = _loc3_.y + this._offsety;
            mc2.x = _loc2_.GetPosition().x;
            mc2.y = _loc2_.GetPosition().y + this._offsety;
         }
         _loc4_ = 0;
         while(_loc4_ < chars.length)
         {
            if(chars[_loc4_].isDie)
            {
               chars.splice(_loc4_,1);
               break;
            }
            _loc4_++;
         }
         if(this.chars.length == 0)
         {
            this.gameObject.Destroy();
         }
      }
      
      private function onTweenFadeOutComplete(param1:*) : void
      {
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

