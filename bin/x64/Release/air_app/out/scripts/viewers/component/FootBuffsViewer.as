package viewers.component
{
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.net.AssetsURL;
   import flash.display.Sprite;
   
   public class FootBuffsViewer extends Sprite
   {
      
      private var buffs:Object;
      
      private var vs:Array;
      
      public function FootBuffsViewer()
      {
         super();
      }
      
      public function Destroy() : void
      {
         var _loc1_:FootBuff = null;
         if(buffs)
         {
            for(var _loc2_ in buffs)
            {
               _loc1_ = buffs[_loc2_];
               _loc1_.Destroy();
               delete buffs[_loc2_];
            }
         }
         this.removeChildren();
         if(vs)
         {
            if(vs.length > 0)
            {
               vs.length = 0;
            }
         }
         buffs = null;
         vs = null;
      }
      
      public function add(param1:BuffVO, param2:int, param3:int) : void
      {
         var _loc5_:String = null;
         if(!buffs)
         {
            buffs = {};
         }
         if(!vs)
         {
            vs = [];
         }
         var _loc4_:FootBuff = buffs[param1.config.id];
         if(!_loc4_)
         {
            _loc4_ = new FootBuff();
            _loc4_.x = param2;
            _loc4_.y = param3;
            buffs[param1.config.id] = _loc4_;
            _loc5_ = AssetsURL.getIconUrl("buff/" + param1.config.footIcon);
            _loc4_.loadBg(_loc5_);
            this.vs.push(_loc4_);
         }
         else
         {
            _loc4_.visible = true;
         }
         _loc4_.update(calTotal(param1));
         this.addChild(_loc4_);
         reposBuffUI();
      }
      
      public function remove(param1:BuffVO) : void
      {
         if(!buffs)
         {
            buffs = {};
         }
         if(!vs)
         {
            vs = [];
         }
         var _loc2_:FootBuff = buffs[param1.config.id];
         if(_loc2_ && _loc2_.parent && _loc2_.parent.contains(_loc2_))
         {
            _loc2_.visible = false;
            this.removeChild(_loc2_);
         }
         reposBuffUI();
      }
      
      private function reposBuffUI() : void
      {
         var _loc1_:FootBuff = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < vs.length)
         {
            _loc1_ = vs[_loc4_];
            if(_loc1_ && _loc1_.visible)
            {
               _loc2_++;
            }
            _loc4_++;
         }
         var _loc3_:int = -(_loc2_ - 1) * 17;
         _loc4_ = 0;
         while(_loc4_ < vs.length)
         {
            _loc1_ = vs[_loc4_];
            if(_loc1_ && _loc1_.visible)
            {
               _loc1_.x = _loc3_;
               _loc3_ += 34;
            }
            _loc4_++;
         }
      }
      
      private function calTotal(param1:BuffVO) : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 1;
         if(param1.childrens)
         {
            _loc3_ = 0;
            while(_loc3_ < param1.childrens.length)
            {
               if(param1.childrens[_loc3_].config.id == param1.config.id)
               {
                  _loc2_++;
               }
               _loc3_++;
            }
         }
         return _loc2_;
      }
   }
}

