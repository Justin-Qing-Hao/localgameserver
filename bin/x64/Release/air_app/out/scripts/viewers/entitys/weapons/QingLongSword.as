package viewers.entitys.weapons
{
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import models.GameData;
   import models.vo.players.ItemVo;
   import prefabs.scripts.MagicWeaponEntity;
   
   public class QingLongSword extends MagicWeaponEntity
   {
      
      private var _balls:Vector.<Object>;
      
      private var _canReleaseBall:Boolean;
      
      private var _listCD:Array;
      
      public function QingLongSword(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int, param7:ItemVo, param8:LevelParam = null)
      {
         super(param1,param2,param3,param4,param5,param6,param7,param8);
      }
      
      override public function Awake() : void
      {
         super.Awake();
      }
      
      override public function getFly() : Number
      {
         var _loc1_:Object = this.getSkillByAc("skill1").custom;
         if(_loc1_ && _loc1_.cd)
         {
            return _loc1_.cd;
         }
         if(GameData.isDebug)
         {
            return 60;
         }
         return 22;
      }
   }
}

