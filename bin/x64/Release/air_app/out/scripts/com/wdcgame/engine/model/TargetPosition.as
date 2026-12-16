package com.wdcgame.engine.model
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import prefabs.controls.ManFrameControl;
   import prefabs.scripts.ManEntity;
   
   public class TargetPosition
   {
      
      public function TargetPosition()
      {
         super();
      }
      
      private static function inInMulti(param1:GameObject) : GameObject
      {
         var _loc3_:Point = null;
         var _loc2_:Rectangle = null;
         if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
         {
            _loc3_ = new Point(0,0);
            _loc3_ = param1.localToGlobal(_loc3_);
            _loc2_ = new Rectangle(0,0,940,590);
            if(!_loc2_.containsPoint(_loc3_))
            {
               param1 = null;
            }
         }
         return param1;
      }
      
      private static function cal20(param1:int, param2:SkillParam, param3:GameObject) : Vector2D
      {
         var _loc4_:Vector2D = Vector2D.getV2(param3.Position.x,param3.Position.y);
         _loc4_.x = _loc4_.x + param2.summonCoord.x * param3.DirectionX;
         _loc4_.y += param2.summonCoord.y;
         if(param3 && param3.screenRangeConfigVo)
         {
            if(_loc4_.x <= param3.screenRangeConfigVo.x + 100)
            {
               _loc4_.x = param3.screenRangeConfigVo.x + 100;
            }
            else if(_loc4_.x >= param3.screenRangeConfigVo.x + param3.screenRangeConfigVo.width - 100)
            {
               _loc4_.x = param3.screenRangeConfigVo.x + param3.screenRangeConfigVo.width - 100;
            }
            if(_loc4_.y <= param3.screenRangeConfigVo.y + 100)
            {
               _loc4_.y = param3.screenRangeConfigVo.y + 100;
            }
            else if(_loc4_.y >= param3.screenRangeConfigVo.y + param3.screenRangeConfigVo.height - 100)
            {
               _loc4_.y = param3.screenRangeConfigVo.y + param3.screenRangeConfigVo.height - 100;
            }
         }
         return _loc4_;
      }
      
      private static function cal61(param1:int, param2:SkillParam, param3:GameObject) : Vector2D
      {
         var _loc5_:GameObject = null;
         var _loc7_:Vector.<GameObject> = undefined;
         var _loc6_:CharEntity = param3.getComponent(CharEntity) as CharEntity;
         _loc5_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(param3.Position.x,param3.campId,param3.Position.x,_loc6_.hasNoHideEffect());
         var _loc4_:Vector2D = Vector2D.getV2(param3.Position.x,param3.Position.y);
         if(_loc5_)
         {
            _loc5_ = inInMulti(param3);
            if(_loc5_)
            {
               _loc4_.x = _loc5_.Position.x;
            }
         }
         if(!_loc5_ && param3.getComponent(ManFrameControl))
         {
            _loc5_ = GameFrame.battleModelManager.getManInFrontNearNoMeCamp(param3.Position.x,param3.campId,param3.Position.x,_loc6_.hasNoHideEffect());
            if(!_loc5_)
            {
               _loc7_ = GameFrame.battleModelManager.getManNoMeCamp(param3.campId,_loc6_.hasNoHideEffect());
               if(_loc7_.length > 0)
               {
                  _loc5_ = _loc7_[0];
               }
            }
         }
         if(!_loc5_)
         {
            if(param2.noTargetLocateParent)
            {
               _loc4_.x = _loc6_.GetPosition().x;
            }
         }
         return _loc4_;
      }
      
      private static function cal63(param1:int, param2:SkillParam, param3:GameObject) : Vector2D
      {
         return TargetPosition.cal61(param1,param2,param3);
      }
      
      private static function cal64(param1:int, param2:SkillParam, param3:GameObject) : Vector2D
      {
         var _loc5_:ManEntity = null;
         var _loc4_:Vector2D = Vector2D.getV2(param3.Position.x,param3.Position.y);
         var _loc6_:Rectangle = param2.skillConfig.atkRange.clone();
         _loc6_.y = _loc6_.y + param3.Position.y;
         var _loc10_:Rectangle = _loc6_.clone();
         _loc10_.x = 0;
         _loc10_.width = Math.abs(_loc6_.right);
         var _loc11_:Rectangle = _loc6_.clone();
         _loc11_.x = 0;
         _loc11_.width = Math.abs(_loc6_.left);
         if(param3.DirectionX == -1)
         {
            _loc10_.x = param3.Position.x - _loc10_.width;
            _loc11_.x = param3.Position.x + _loc11_.x;
         }
         else
         {
            _loc10_.x = param3.Position.x;
            _loc11_.x = param3.Position.x - _loc11_.width;
         }
         var _loc7_:GameObject = GameFrame.battleModelManager.getManInRectNearNoMeCampPlayer(_loc10_,param3);
         if(!_loc7_)
         {
            _loc7_ = GameFrame.battleModelManager.getManInRectNearNoMeCampPlayer(_loc11_,param3);
         }
         if(_loc7_)
         {
            _loc4_.x = _loc7_.Position.x;
            _loc4_.y = _loc7_.Position.y;
            _loc5_ = _loc7_.getComponent(ManEntity) as ManEntity;
            if(_loc5_)
            {
               if(_loc5_.userVo && _loc5_.userVo.configVo && _loc5_.userVo.configVo.bodyRec)
               {
                  _loc4_.y += 60;
                  _loc4_.y += _loc5_.userVo.configVo.bodyRec.y;
                  _loc4_.y += _loc5_.userVo.configVo.bodyRec.height / 2;
               }
            }
         }
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         if(param2.summonCoord)
         {
            _loc9_ = param2.summonCoord.x;
            _loc8_ = param2.summonCoord.y;
         }
         _loc4_.x += _loc9_ * param3.DirectionX;
         _loc4_.y += _loc8_;
         if(param2.type == 11)
         {
            if(param3 && param3.screenRangeConfigVo)
            {
               if(_loc4_.x <= param3.screenRangeConfigVo.x + 100)
               {
                  _loc4_.x = param3.screenRangeConfigVo.x + 100;
               }
               else if(_loc4_.x >= param3.screenRangeConfigVo.x + param3.screenRangeConfigVo.width - 100)
               {
                  _loc4_.x = param3.screenRangeConfigVo.x + param3.screenRangeConfigVo.width - 100;
               }
               if(_loc4_.y <= param3.screenRangeConfigVo.y + 100)
               {
                  _loc4_.y = param3.screenRangeConfigVo.y + 100;
               }
               else if(_loc4_.y >= param3.screenRangeConfigVo.y + param3.screenRangeConfigVo.height - 100)
               {
                  _loc4_.y = param3.screenRangeConfigVo.y + param3.screenRangeConfigVo.height - 100;
               }
            }
         }
         return _loc4_;
      }
      
      private static function cal267(param1:int, param2:SkillParam, param3:GameObject) : Vector2D
      {
         var _loc5_:GameObject = null;
         var _loc9_:int = 0;
         var _loc8_:Point = null;
         var _loc7_:Rectangle = null;
         var _loc4_:Vector2D = Vector2D.getV2(param3.Position.x,param3.Position.y);
         var _loc6_:Vector.<GameObject> = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(param3);
         _loc9_ = 0;
         while(_loc9_ < _loc6_.length)
         {
            _loc5_ = _loc6_[_loc9_];
            if(_loc5_)
            {
               _loc8_ = new Point(_loc5_.Position.x,_loc5_.Position.y);
               _loc7_ = new Rectangle(param3.screenRangeConfigVo.x,param3.screenRangeConfigVo.y,param3.screenRangeConfigVo.width,param3.screenRangeConfigVo.height);
               if(_loc7_.containsPoint(_loc8_))
               {
                  break;
               }
               _loc5_ = null;
            }
            _loc9_++;
         }
         if(_loc5_)
         {
            _loc4_.x = _loc5_.Position.x;
            _loc4_.y = _loc5_.Position.y;
         }
         if(param2.useTargetOffset)
         {
            _loc4_.x += param2.targetOffset.x * param3.DirectionX;
            if(_loc4_.x < 0)
            {
               _loc4_.x = 10;
            }
            if(_loc4_.x >= param3.screenRangeConfigVo.x + param3.screenRangeConfigVo.width)
            {
               _loc4_.x = param3.screenRangeConfigVo.x + param3.screenRangeConfigVo.width - 100;
            }
            _loc4_.y = param2.targetOffset.y;
         }
         return _loc4_;
      }
      
      private static function cal153(param1:int, param2:SkillParam, param3:GameObject) : Vector2D
      {
         var _loc6_:GameObject = null;
         var _loc5_:ManEntity = null;
         var _loc8_:CharEntity = param3.getComponent(CharEntity) as CharEntity;
         var _loc9_:LevelParam = GameFrame.battleModelManager.levelInfo;
         var _loc7_:Rectangle = new Rectangle(0,0,940,0);
         _loc7_.x = _loc7_.x + 10;
         _loc7_.width - 20;
         _loc6_ = GameFrame.battleModelManager.getManInNearViewInScreen(param3.Position.clone(),param3.campId,false,_loc8_.hasNoHideEffect(),null,null,_loc7_);
         var _loc4_:Vector2D = Vector2D.getV2(param3.Position.x,param3.Position.y);
         if(_loc6_)
         {
            _loc4_.x = _loc6_.Position.x;
            _loc4_.y = _loc6_.Position.y;
         }
         if(!_loc6_)
         {
            if(param2.noTargetLocateParent)
            {
            }
            _loc4_.y -= 60;
         }
         if(_loc6_)
         {
            _loc5_ = _loc6_.getComponent(ManEntity) as ManEntity;
            if(_loc5_)
            {
               if(_loc5_.userVo && _loc5_.userVo.configVo && _loc5_.userVo.configVo.bodyRec)
               {
                  _loc4_.y += _loc5_.userVo.configVo.bodyRec.y;
                  _loc4_.y += _loc5_.userVo.configVo.bodyRec.height / 2;
                  if(_loc4_.y < 0)
                  {
                     _loc4_.y = 50;
                  }
               }
            }
         }
         return _loc4_;
      }
      
      private static function cal265(param1:int, param2:SkillParam, param3:GameObject) : Vector2D
      {
         var _loc5_:GameObject = null;
         var _loc6_:Vector.<GameObject> = undefined;
         var _loc8_:Point = null;
         var _loc7_:Rectangle = null;
         var _loc4_:Vector2D = Vector2D.getV2(param3.Position.x,param3.Position.y);
         var _loc9_:int = 0;
         _loc6_ = GameFrame.battleModelManager.getManNoMeCampPlayerPriority(param3);
         _loc9_ = 0;
         while(_loc9_ < _loc6_.length)
         {
            _loc5_ = _loc6_[_loc9_];
            if(_loc5_)
            {
               _loc8_ = new Point(0,0);
               _loc8_ = _loc5_.localToGlobal(_loc8_);
               _loc7_ = new Rectangle(0,0,940,600);
               if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isMultiplayer)
               {
                  break;
               }
               if(_loc7_.containsPoint(_loc8_))
               {
                  break;
               }
               _loc5_ = null;
            }
            _loc9_++;
         }
         if(_loc5_)
         {
            _loc4_.x = _loc5_.Position.x + param2.summonCoord.x;
            _loc4_.y = _loc5_.Position.y + param2.summonCoord.y;
         }
         if(param3 && param3.screenRangeConfigVo)
         {
            if(_loc4_.x <= param3.screenRangeConfigVo.x + 100)
            {
               _loc4_.x = param3.screenRangeConfigVo.x + 100;
            }
            else if(_loc4_.x >= param3.screenRangeConfigVo.x + param3.screenRangeConfigVo.width - 100)
            {
               _loc4_.x = param3.screenRangeConfigVo.x + param3.screenRangeConfigVo.width - 100;
            }
            if(_loc4_.y <= param3.screenRangeConfigVo.y + 100)
            {
               _loc4_.y = param3.screenRangeConfigVo.y + 100;
            }
            else if(_loc4_.y >= param3.screenRangeConfigVo.y + param3.screenRangeConfigVo.height - 100)
            {
               _loc4_.y = param3.screenRangeConfigVo.y + param3.screenRangeConfigVo.height - 100;
            }
         }
         return _loc4_;
      }
      
      public static function getPos(param1:int, param2:SkillParam, param3:GameObject) : Vector2D
      {
         var _loc4_:Vector2D = null;
         try
         {
            _loc4_ = TargetPosition["cal" + param1](param1,param2,param3);
         }
         catch(error:Error)
         {
            _loc4_ = null;
         }
         return _loc4_;
      }
   }
}

