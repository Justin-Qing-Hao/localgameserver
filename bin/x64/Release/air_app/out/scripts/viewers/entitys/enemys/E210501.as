package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.MonsterEntity;
   
   public class E210501 extends MonsterEntity
   {
      
      private var currSkillConfig:SkillConfigVO;
      
      private var skill4_assetLink:String;
      
      private var skill4_pos:Array = [];
      
      public function E210501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         var _loc6_:Object = null;
         var _loc10_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         if(param1 == "skill4")
         {
            this.currSkillConfig = getSkillByAc("skill4");
            if(this.currSkillConfig)
            {
               if(!this.currSkillConfig.custom)
               {
                  this.currSkillConfig.custom = {};
               }
               _loc6_ = this.currSkillConfig.custom;
               if(_loc6_)
               {
                  this.skill4_pos = [];
                  this.skill4_assetLink = _loc6_.assetLink;
                  _loc10_ = 0;
                  while(_loc10_ < _loc6_.summonCoord.length)
                  {
                     _loc3_ = int(_loc6_.randCount[_loc10_]);
                     _loc7_ = MathUtils.randNum(_loc10_,_loc6_.summonCoord[_loc10_].length - 1);
                     _loc7_.length = _loc3_;
                     _loc8_ = 0;
                     while(_loc8_ < _loc7_.length)
                     {
                        _loc4_ = int(_loc7_[_loc8_]);
                        _loc9_ = int(_loc6_.summonCoord[_loc10_][_loc4_][0]);
                        _loc5_ = int(_loc6_.summonCoord[_loc10_][_loc4_][1]);
                        this.skill4_pos.push(Vector2D.weak(_loc9_,_loc5_));
                        _loc8_++;
                     }
                     _loc10_++;
                  }
               }
            }
         }
         super.toAttack(param1,param2);
      }
      
      override public function addSkillEntity(param1:SkillParam, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number) : void
      {
         if(this.skill4_assetLink && param1.shootAssetLink == this.skill4_assetLink)
         {
            param2 = this.skill4_pos.shift();
         }
         super.addSkillEntity(param1,param2,param3,param4,param5);
      }
   }
}

