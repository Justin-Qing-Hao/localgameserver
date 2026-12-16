package models.managers
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.utils.Singleton;
   
   public class CacheManager extends Singleton
   {
      
      private var _animators:Array = [];
      
      public function CacheManager()
      {
         super();
      }
      
      public static function getIns() : CacheManager
      {
         return Singleton.getIns(CacheManager);
      }
      
      public function putSkillView(param1:String, param2:Animator) : void
      {
         if(!this._animators[param1])
         {
            this._animators[param1] = [];
         }
         this._animators[param1].push(param2);
      }
      
      public function getSkillView(param1:String) : Animator
      {
         var _loc2_:Array = this._animators[param1] || [];
         if(_loc2_.length > 0)
         {
            return _loc2_.shift();
         }
         return null;
      }
      
      public function clear() : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc1_:Animator = null;
         var _loc4_:DragonBoneAnimator = null;
         for(var _loc5_:String in this._animators)
         {
            _loc2_ = this._animators[_loc5_];
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc1_ = _loc2_[_loc3_];
               if(_loc1_)
               {
                  _loc1_.cacheName = null;
                  _loc1_.Destroy();
               }
               _loc4_ = _loc2_[_loc3_] as DragonBoneAnimator;
               if(_loc4_)
               {
                  _loc4_.dispose();
               }
               _loc3_++;
            }
            delete this._animators[_loc5_];
         }
      }
   }
}

