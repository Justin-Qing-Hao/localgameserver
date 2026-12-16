package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.model.ScreenRangeConfigVO;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class ChangeScreenRangeEntity extends TriggerEntity
   {
      
      public function ChangeScreenRangeEntity(param1:ObjectVO)
      {
         super(param1);
      }
      
      override protected function onEnter() : void
      {
         var _loc6_:ScreenRangeConfigVO = null;
         var _loc4_:Array = null;
         var _loc3_:String = null;
         var _loc1_:Array = null;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         super.onEnter();
         var _loc2_:LevelParam = GameFrame.battleModelManager.levelInfo;
         if(_loc2_)
         {
            _loc6_ = _loc2_.getCurrScreenRangeConfigVO();
            _loc4_ = [_loc6_];
            if(this.objectVo.properties.hasOwnProperty("screens"))
            {
               _loc4_.length = 0;
               _loc3_ = this.objectVo.properties.screens;
               _loc1_ = _loc3_.split(";");
               _loc7_ = 0;
               while(_loc7_ < _loc1_.length)
               {
                  _loc6_ = _loc2_.getScreenRangeConfigVOByScreenId(_loc1_[_loc7_]);
                  _loc4_.push(_loc6_);
                  _loc7_++;
               }
            }
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc6_ = _loc4_[_loc5_];
               if(_loc6_)
               {
                  if(this.objectVo.properties.hasOwnProperty("x"))
                  {
                     _loc6_.x = this.objectVo.properties.x;
                  }
                  if(this.objectVo.properties.hasOwnProperty("y"))
                  {
                     _loc6_.y = this.objectVo.properties.y;
                  }
                  if(this.objectVo.properties.hasOwnProperty("width"))
                  {
                     _loc6_.width = this.objectVo.properties.width;
                  }
                  if(this.objectVo.properties.hasOwnProperty("height"))
                  {
                     _loc6_.height = this.objectVo.properties.height;
                  }
               }
               _loc5_++;
            }
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc2_:String = null;
         var _loc4_:GameObject = null;
         super.OnSensorExit(param1);
         if(param1.body == this.body)
         {
            if(param1.otherGameObject.tags.indexOf(this.objectVo.properties.whoTriggerTag) > -1)
            {
               _loc3_ = _enters.indexOf(param1.otherGameObject);
               _enters.splice(_loc3_,1);
               whoExit(param1.otherGameObject);
               if(this.objectVo.properties.hasOwnProperty("onExitTriggerNames"))
               {
                  _loc5_ = this.objectVo.properties["onExitTriggerNames"].split(";");
                  _loc6_ = 0;
                  while(_loc6_ < _loc5_.length)
                  {
                     _loc2_ = _loc5_[_loc6_];
                     _loc4_ = GameObject.FindGameObjectByName(_loc2_);
                     if(_loc4_)
                     {
                        _loc4_.TriggerIn(this.gameObject);
                     }
                     _loc6_++;
                  }
               }
            }
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         onEnter();
      }
      
      override public function OnSensorOnGoing(param1:Collision2D) : void
      {
         super.OnSensorOnGoing(param1);
         if(this._enters.length > 0)
         {
            this.onEnter();
         }
      }
   }
}

