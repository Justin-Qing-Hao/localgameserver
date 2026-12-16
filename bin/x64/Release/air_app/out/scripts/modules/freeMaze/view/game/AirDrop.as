package modules.freeMaze.view.game
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import models.vo.module.FreeMazeCommon;
   import modules.freeMaze.model.BuffDataManager;
   import modules.freeMaze.utils.FMConst;
   import modules.freeMaze.utils.FMUnify;
   import modules.freeMaze.view.edit.BasicEdit;
   import modules.freeMaze.view.item.BasicItem;
   
   public class AirDrop extends BasicEdit
   {
      
      protected var parachute:MovieClip;
      
      protected var isFall:Boolean;
      
      protected var buffContainer:Sprite;
      
      protected var fps:int = 0;
      
      public function AirDrop()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         buffContainer = new Sprite();
         this.addChild(buffContainer);
      }
      
      private function setData(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(isRefresh)
         {
            if(param1 % 16 == 0)
            {
               if(parachute == null)
               {
                  _loc2_ = Math.random();
                  _loc3_ = FreeMazeCommon.airDrop;
                  if(_loc2_ < _loc3_)
                  {
                     this.isFall = true;
                     parachute = this.addMovieClip("parachute");
                     parachute.x = 50 + Math.random() * (590 - 100);
                     parachute.y = -parachute.height;
                  }
               }
            }
         }
      }
      
      public function onLoop(param1:Array, param2:Sprite) : void
      {
         var _loc4_:BasicItem = null;
         loopShowBuff();
         var _loc3_:Number = Number(FMUnify.gameOverData["time"]);
         if(isNaN(_loc3_))
         {
            return;
         }
         if(FMConst.isGameTime == false)
         {
            return;
         }
         var _loc6_:int = BuffDataManager.getIns().inCnt;
         var _loc5_:Number = BuffDataManager.getIns().outCnt / _loc6_;
         if(_loc6_ < 100 || _loc5_ > 0.01)
         {
            return;
         }
         if(_loc3_ > 0)
         {
            this.setData(_loc3_);
            if(this.isFall)
            {
               parachute.y += 2;
               for each(_loc4_ in param1)
               {
                  if(parachute.hit.hitTestObject(_loc4_))
                  {
                     parachute.y = _loc4_.y + 10;
                     parachute.gotoAndStop(1 + Math.ceil(Math.random() * 5));
                     this.isFall = false;
                  }
               }
            }
         }
         if(this.isFall == false)
         {
            if(parachute)
            {
               if(parachute.hitTestObject(param2))
               {
                  BuffDataManager.getIns().getDataByIndex(parachute.currentFrame);
                  this.remove();
                  this.showBuff();
               }
            }
         }
      }
      
      private function get isRefresh() : Boolean
      {
         return this.fps % 30 == 0;
      }
      
      private function loopShowBuff() : void
      {
         if(isRefresh)
         {
            this.fps = 0;
            this.showBuff();
         }
         this.fps++;
      }
      
      public function showBuff() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:Array = BuffDataManager.getIns().array;
         buffContainer.removeChildren();
         if(_loc1_.length > 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc1_.length)
            {
               _loc2_ = this.addMovieClip("parachute");
               _loc2_.gotoAndStop(_loc1_[_loc3_]);
               _loc2_.y = 40;
               _loc2_.x = 20 + _loc3_ * 40;
               buffContainer.addChild(_loc2_);
               _loc3_++;
            }
         }
      }
      
      private function remove() : void
      {
         if(parachute)
         {
            this.removeChild(parachute);
            parachute = null;
         }
      }
      
      public function clear() : void
      {
         this.isFall = false;
         this.remove();
         this.buffContainer.removeChildren();
         this.fps = 0;
      }
   }
}

