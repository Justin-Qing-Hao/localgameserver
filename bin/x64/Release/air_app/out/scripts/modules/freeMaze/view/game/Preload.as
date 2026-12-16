package modules.freeMaze.view.game
{
   import flash.utils.setTimeout;
   import modules.freeMaze.view.edit.BasicEdit;
   import modules.utils.IconLoad;
   import org.moon.event.MoonEvent;
   
   public class Preload extends BasicEdit
   {
      
      protected var total:int;
      
      protected var curr:int;
      
      protected var isTime:Boolean;
      
      protected var isLoad:Boolean;
      
      public function Preload()
      {
         super();
         this.mainPanel = this.addMovieClipAt("loadUI");
         this.createTitleText(326,275,306,"正在布置迷宫，请稍等……",0,"center",28,5516576);
      }
      
      public function setData(param1:String) : void
      {
         var _loc6_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:IconLoad = null;
         curr = total = 0;
         isLoad = false;
         isTime = false;
         setTimeout(timeComplete,2000);
         var _loc5_:Object = JSON.parse(param1);
         if(_loc5_.hasOwnProperty("skin"))
         {
            _loc6_ = _loc5_.skin;
            for(var _loc3_:String in _loc6_)
            {
               _loc4_ = int(_loc6_[_loc3_]);
               if(_loc4_ > 0)
               {
                  total = total + 1;
                  _loc2_ = new IconLoad();
                  _loc2_.newAddEventListener("complete",loadComplete);
                  _loc2_.load(_loc2_.getIconUrlByType("freeMaze",_loc4_ + "_" + _loc3_ + ".png"));
                  this.addChildAt(_loc2_,0);
               }
            }
            if(total == 0)
            {
               isLoad = true;
               checkComplete();
            }
         }
         else
         {
            isLoad = true;
            checkComplete();
         }
      }
      
      protected function timeComplete() : void
      {
         isTime = true;
         checkComplete();
      }
      
      protected function loadComplete(param1:MoonEvent) : void
      {
         curr = curr + 1;
         if(curr == total)
         {
            isLoad = true;
            checkComplete();
         }
      }
      
      protected function checkComplete() : void
      {
         if(isLoad && isTime)
         {
            this.removeFromParent();
            this.newDispatchEvent("complete");
         }
      }
   }
}

