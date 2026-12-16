package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   
   public class ImageEntity extends ComponentBase
   {
      
      private var deleteByShowStageClear:Boolean;
      
      private var _needCheedComplete:Boolean;
      
      private var _ani:MovieClipAnimator;
      
      public function ImageEntity()
      {
         super();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(this.gameObject.active == false)
         {
            this.gameObject.active = true;
         }
      }
      
      override public function TriggerInPlay(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(this.gameObject.active == false)
         {
            this.gameObject.active = true;
         }
         var _loc2_:MovieClipAnimator = this.gameObject.getComponent(MovieClipAnimator) as MovieClipAnimator;
         if(_loc2_)
         {
            if(this.gameObject.objectVo.properties.hasOwnProperty("playCompleteTriggerNames"))
            {
               this._needCheedComplete = true;
               this._ani = _loc2_;
            }
            _loc2_.Resume();
         }
      }
      
      override public function Awake() : void
      {
         super.Awake();
         deleteByShowStageClear = false;
         if(this.gameObject.objectVo.properties.hasOwnProperty("deleteByShowStageClear"))
         {
            deleteByShowStageClear = true;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc3_:GameObject = null;
         super.doInAdvance(param1);
         if(this.deleteByShowStageClear)
         {
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isShowStageClear)
            {
               this.onDeleteByShowStageClear();
               gameObject.FlagDelete();
            }
         }
         if(this._needCheedComplete)
         {
            if(this._ani)
            {
               if(this._ani.currentFrame + 1 >= this._ani.TotalFrame)
               {
                  _loc4_ = this.gameObject.objectVo.properties["playCompleteTriggerNames"].split(";");
                  _loc5_ = 0;
                  while(_loc5_ < _loc4_.length)
                  {
                     _loc2_ = _loc4_[_loc5_];
                     _loc3_ = GameObject.FindGameObjectByName(_loc2_);
                     if(_loc3_)
                     {
                        _loc3_.TriggerIn(this.gameObject);
                     }
                     _loc5_++;
                  }
                  this._needCheedComplete = false;
               }
            }
         }
      }
      
      private function onDeleteByShowStageClear() : void
      {
      }
   }
}

