package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.MonsterEntity;
   
   public class E220601 extends MonsterEntity
   {
      
      private var skill5Cus:Object;
      
      private var coordRnd:Array;
      
      public function E220601(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         if(param1 == "skill5" || param1 == "protect")
         {
            this.coordRnd = ArrayUtils.randNum(0,2);
         }
         super.ToAttack(param1,param2);
      }
      
      override public function addSkillEntity(param1:SkillParam, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number) : void
      {
         var _loc6_:Array = null;
         if(param1.shootAssetLink == "skill5_2" || param1.shootAssetLink == "skill5_3")
         {
            if(!skill5Cus)
            {
               skill5Cus = param1.skillConfig.custom.summonCoord;
            }
            _loc6_ = skill5Cus[this.coordRnd.shift()];
            param2.x = _loc6_[0];
            param2.y = _loc6_[1];
         }
         super.addSkillEntity(param1,param2,param3,param4,param5);
      }
   }
}

