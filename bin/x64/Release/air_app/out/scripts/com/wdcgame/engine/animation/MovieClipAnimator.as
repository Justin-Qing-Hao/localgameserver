package com.wdcgame.engine.animation
{
   import com.wdcgame.engine.display.McClip;
   import com.wdcgame.engine.model.ManResourceVO;
   
   public class MovieClipAnimator extends Animator
   {
      
      private var _manres:ManResourceVO;
      
      public function MovieClipAnimator(param1:ManResourceVO)
      {
         super();
         this._manres = param1;
      }
      
      public function get manres() : ManResourceVO
      {
         return _manres;
      }
      
      override public function Play(param1:String) : void
      {
         var _loc2_:Class = null;
         var _loc3_:McClip = null;
         if(!getClip(param1))
         {
            _loc2_ = _manres.loaderInfo.applicationDomain.getDefinition(param1) as Class;
            _loc3_ = new McClip(_loc2_);
            this.addClip(param1,_loc3_);
         }
         super.Play(param1);
      }
      
      override public function DirectPlay(param1:Class, param2:int) : void
      {
         super.DirectPlay(param1,param2);
         var _loc3_:McClip = new McClip(param1);
         _loc3_.loop = param2;
         this.addClip("",_loc3_);
         _currentClip = _loc3_;
         super.Play("");
      }
      
      override public function GodAndPlay(param1:String, param2:int) : void
      {
         var _loc3_:Class = null;
         var _loc4_:McClip = null;
         if(!getClip(param1))
         {
            _loc3_ = _manres.loaderInfo.applicationDomain.getDefinition(param1) as Class;
            _loc4_ = new McClip(_loc3_);
            _loc4_.loop = param2;
            this.addClip(param1,_loc4_);
         }
         Play(param1);
      }
      
      override public function gotoAndPlay(param1:int) : void
      {
         this._currentClip.GotoAndPlay(param1);
      }
      
      override public function OnDestroy() : void
      {
         super.OnDestroy();
         this._manres = null;
      }
   }
}

