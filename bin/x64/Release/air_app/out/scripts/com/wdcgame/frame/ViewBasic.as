package com.wdcgame.frame
{
   import flash.display.Sprite;
   import flash.events.Event;
   
   public class ViewBasic extends Sprite implements IObject
   {
      
      protected var _uiClass:Class;
      
      protected var _mc:*;
      
      private var _deleted:Boolean;
      
      public function ViewBasic(param1:Class)
      {
         super();
         _uiClass = param1;
         drawUI();
         if(stage)
         {
            __ADDED_TO_STAGE(null);
         }
         else
         {
            addEventListener("addedToStage",__ADDED_TO_STAGE);
         }
      }
      
      private function __ADDED_TO_STAGE(param1:Event) : void
      {
         removeEventListener("addedToStage",__ADDED_TO_STAGE);
         addEventListener("removedFromStage",onRemoveFromStage);
         init();
      }
      
      protected function onRemoveFromStage(param1:Event) : void
      {
         removeEventListener("removedFromStage",onRemoveFromStage);
      }
      
      protected function init() : void
      {
      }
      
      protected function drawUI() : void
      {
         if(_uiClass)
         {
            _mc = new _uiClass();
            addChild(_mc);
         }
      }
      
      private function todestroy() : void
      {
         Deleted = true;
         this.removeChildren();
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         _uiClass = null;
         _mc = null;
      }
      
      public function get mc() : *
      {
         return _mc;
      }
      
      public function get Deleted() : Boolean
      {
         return _deleted;
      }
      
      public function set Deleted(param1:Boolean) : void
      {
         _deleted = param1;
      }
      
      public function Destroy() : void
      {
         todestroy();
      }
   }
}

