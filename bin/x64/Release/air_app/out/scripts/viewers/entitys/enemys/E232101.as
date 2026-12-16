package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E232101 extends MonsterEntity
   {
      
      public function E232101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc1_:GameObject = null;
         var _loc2_:int = 0;
         super.Awake();
         try
         {
            _loc2_ = 0;
            while(_loc2_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc1_ = GameFrame.battleModelManager.getEntityByUservoUId(GameFrame.battleModelManager.levelInfo.users[_loc2_].userId);
               if(_loc1_ && _loc1_.campId != this.gameObject.campId)
               {
                  GameFrame.battleModelManager.addHatredEntity(gameObject,_loc1_,100000 * (_loc2_ + 1));
               }
               _loc2_++;
            }
         }
         catch(error:Error)
         {
         }
      }
   }
}

