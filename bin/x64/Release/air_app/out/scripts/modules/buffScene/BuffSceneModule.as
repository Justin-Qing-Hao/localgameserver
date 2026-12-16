package modules.buffScene
{
   import com.ywxgame.models.manager.BuffSceneManager;
   import models.GameData;
   import models.managers.UserModelManager;
   import modules.BasicModule;
   import modules.buffScene.view.BuffIconView;
   import modules.utils.Unify;
   
   public class BuffSceneModule extends BasicModule
   {
      
      private var buffIcons:Array;
      
      private var p2BuffIcons:Array;
      
      public function BuffSceneModule()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:BuffIconView = null;
         if(buffIcons)
         {
            clearData();
         }
         buffIcons = [];
         var _loc4_:Array = BuffSceneManager.getIns().buffServerVos;
         var _loc2_:int = int(_loc4_.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc1_ = new BuffIconView(_loc4_[_loc3_]);
            this.addChild(_loc1_);
            buffIcons.push(_loc1_);
            _loc3_++;
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            p2BuffIcons = [];
            _loc3_ = 0;
            while(_loc3_ < _loc4_.length)
            {
               _loc1_ = new BuffIconView(_loc4_[_loc3_]);
               this.addChild(_loc1_);
               p2BuffIcons.push(_loc1_);
               _loc3_++;
            }
         }
         if(GameData.playerPos == "battle")
         {
            setBattlePosition();
         }
         else
         {
            setScenePosition();
         }
      }
      
      public function setScenePosition() : void
      {
         if(buffIcons)
         {
            if(Unify.hasP2)
            {
               Unify.displayRank(buffIcons,2,1,1,6,180);
            }
            else
            {
               Unify.displayRank(buffIcons,2,1,1,6,90);
            }
         }
         if(UserModelManager.getIns().playerUserVo2 && p2BuffIcons)
         {
            Unify.hide(p2BuffIcons);
         }
      }
      
      public function setBattlePosition() : void
      {
         if(buffIcons)
         {
            Unify.displayRank(buffIcons,buffIcons.length,1,0,70,-2065);
         }
         if(UserModelManager.getIns().playerUserVo2 && p2BuffIcons)
         {
            Unify.show(p2BuffIcons);
            Unify.displayRank(p2BuffIcons,p2BuffIcons.length,1,0,840,-2065,-1);
         }
      }
      
      private function clearData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BuffIconView = null;
         _loc2_ = 0;
         while(_loc2_ < buffIcons.length)
         {
            _loc1_ = buffIcons[_loc2_];
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         buffIcons = null;
         if(p2BuffIcons)
         {
            _loc2_ = 0;
            while(_loc2_ < p2BuffIcons.length)
            {
               _loc1_ = p2BuffIcons[_loc2_];
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            p2BuffIcons = null;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

