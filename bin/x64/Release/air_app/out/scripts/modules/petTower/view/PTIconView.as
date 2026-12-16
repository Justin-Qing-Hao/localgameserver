package modules.petTower.view
{
   import com.ywxgame.models.manager.PetTowerManager;
   import flash.display.MovieClip;
   import models.vo.pet.PetChallengDungeonVo;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   
   public class PTIconView extends BasicView
   {
      
      private var maps:Array;
      
      public function PTIconView(param1:MovieClip)
      {
         this.mainPanel = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         maps = [];
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            _loc1_ = mainPanel["mapIcon" + _loc2_];
            _loc1_.title.stop();
            maps.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function updateData() : void
      {
         var _loc3_:Boolean = false;
         var _loc5_:int = 0;
         var _loc4_:PetChallengDungeonVo = null;
         var _loc1_:MovieClip = null;
         var _loc2_:Array = PetTowerManager.getIns().currLevelConfigs;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc5_];
            _loc1_ = maps[_loc5_];
            _loc1_.title.gotoAndStop(3);
            imageIsGray(_loc1_.container,false);
            if(PetTowerManager.getIns().isPassByLevel(_loc4_.id))
            {
               _loc1_.title.gotoAndStop(2);
               imageIsGray(_loc1_.container,true);
            }
            else if(PetTowerManager.getIns().isPassByLevel(_loc4_.prevId) && !PetTowerManager.getIns().isPassByLevel(_loc4_.nextId))
            {
               _loc1_.title.gotoAndStop(1);
               _loc3_ = true;
            }
            addLoadIcon(_loc1_.container,_loc4_.icon);
            _loc5_++;
         }
         if(!_loc3_ && !PetTowerManager.getIns().canGoNextLayer)
         {
            _loc1_ = maps[0];
            _loc1_.title.gotoAndStop(1);
         }
      }
      
      private function addLoadIcon(param1:MovieClip, param2:String) : void
      {
         param1.removeChildren();
         var _loc3_:IconLoad = new IconLoad();
         _loc3_.load(_loc3_.getIconUrlByType("petTower",param2));
         param1.addChild(_loc3_);
      }
   }
}

