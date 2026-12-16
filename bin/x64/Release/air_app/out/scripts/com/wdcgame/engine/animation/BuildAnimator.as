package com.wdcgame.engine.animation
{
   import com.wdcgame.engine.display.BitmapClip;
   import com.wdcgame.engine.display.McClip;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.textures.Texture;
   
   public class BuildAnimator
   {
      
      private var animator:Animator;
      
      private var _isMovieClip:Boolean;
      
      private var _mres_link:Object;
      
      private var effLink:String;
      
      public function BuildAnimator(param1:Animator, param2:ManResourceVO, param3:Object = null, param4:String = null)
      {
         super();
         this.effLink = param4;
         this._mres_link = param3;
         this.animator = param1;
         if(param2)
         {
            if(param2.loaderInfo)
            {
               _isMovieClip = true;
            }
            buildByManRes(param2);
         }
      }
      
      public function buildByManRes(param1:ManResourceVO) : void
      {
         var _loc9_:int = 0;
         var _loc5_:Vector.<Texture> = undefined;
         var _loc4_:BitmapClip = null;
         var _loc3_:Class = null;
         var _loc7_:McClip = null;
         var _loc6_:Array = param1.Names;
         if(_mres_link)
         {
            _loc6_ = [];
            for(var _loc8_:String in _mres_link)
            {
               _loc6_.push(_loc8_);
            }
         }
         var _loc2_:String = "idle";
         if(effLink)
         {
            _loc6_ = [effLink];
         }
         _loc9_ = 0;
         while(_loc9_ < _loc6_.length)
         {
            if(_isMovieClip == false)
            {
               _loc5_ = param1.getTexturesByName(_loc6_[_loc9_]);
               if(!_loc5_ || _loc5_.length == 0)
               {
                  _loc5_ = param1.getTexturesByName(_loc2_);
                  if(!_loc5_ || _loc5_.length == 0)
                  {
                     throw new Error(_loc6_[_loc9_]);
                  }
               }
               _loc4_ = new BitmapClip(_loc5_);
               _loc4_.loop = getAnimationLoop(_loc6_[_loc9_]);
               _loc4_.totalTime = getAnimationTotalTime(_loc6_[_loc9_]);
               this.animator.addClip(_loc6_[_loc9_],_loc4_);
            }
            else
            {
               _loc3_ = param1.loaderInfo.applicationDomain.getDefinition(_loc6_[_loc9_]) as Class;
               _loc7_ = new McClip(_loc3_);
               _loc7_.loop = getAnimationLoop(_loc6_[_loc9_]);
               this.animator.addClip(_loc6_[_loc9_],_loc7_);
            }
            _loc9_++;
         }
         if(_loc6_.length == 0)
         {
         }
      }
      
      protected function getAnimationLoop(param1:String) : int
      {
         if(_mres_link)
         {
            return _mres_link[param1];
         }
         var _loc2_:int = 1;
         if(param1 != "idle")
         {
            if(param1 == "jumpNormal")
            {
               _loc2_ = 0;
            }
            else if(param1 == "dead" || param1 == "dead1" || param1 == "dead2" || param1 == "attack1" || param1 == "attack2" || param1 == "attack3" || param1 == "attack4" || param1 == "attack5" || param1 == "skill1" || param1 == "skill2" || param1 == "skill3" || param1 == "skill4" || param1 == "skill5" || param1 == "appear" || param1 == "protect")
            {
               _loc2_ = 0;
            }
         }
         return _loc2_;
      }
      
      protected function getAnimationTotalTime(param1:String) : Number
      {
         return 0;
      }
   }
}

