package viewers.entitys.enemys
{
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import prefabs.scripts.MonsterEntity;
   
   public class E230501 extends MonsterEntity
   {
      
      private var mids:Array;
      
      private var pos:Array;
      
      private var skill5Cd:Number;
      
      private var birthBuffId:int;
      
      private var temp_pos:Array;
      
      private var _currSkill5Time:Number;
      
      private var _currSkill2Time:Number;
      
      private var summonTime:Number;
      
      public function E230501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this.manConfig.custom && this.manConfig.custom)
         {
            mids = this.manConfig.custom.skill2.summonMids;
            pos = this.manConfig.custom.skill2.summonPos;
            summonTime = this.manConfig.custom.skill2.summonTime;
            skill5Cd = this.manConfig.custom.skill5.cd;
            birthBuffId = this.manConfig.custom.birthBuffId;
         }
         this.temp_pos = pos.concat();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:SkillParam = null;
         super.doInAdvance(param1);
         if(_currSkill2Time > 0)
         {
            _currSkill2Time -= param1;
            if(_currSkill2Time <= 0)
            {
               this.temp_pos = ArrayUtils.randArray(this.pos);
               _loc3_ = 0;
               while(_loc3_ < mids.length)
               {
                  _loc2_ = new SkillParam();
                  _loc2_.x = this.temp_pos[_loc3_][0];
                  _loc2_.y = this.temp_pos[_loc3_][1];
                  _loc2_.type = 9;
                  _loc2_.arrowNum = 1;
                  _loc2_.shootFrame = 0;
                  _loc2_.summonMonster = mids[_loc3_];
                  _loc2_.summonCoord = new Rectangle(0,0,0,0);
                  _loc2_.summonCoordType = 30;
                  _loc2_.summonExistCount = 1;
                  _loc2_.zSort = -100;
                  this.addSkillEntity(_loc2_,Vector2D.weak(_loc2_.x,_loc2_.y),this.GetDirection().clone(),null,0);
                  _loc3_++;
               }
            }
         }
         if(_currSkill5Time > 0)
         {
            _currSkill5Time -= param1;
            if(_currSkill5Time <= 0)
            {
               BuffManager.getIns().createBuffs(this.birthBuffId,this,this);
               this.userVo.nowProScore = 0;
            }
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
         if(CurrentState != "skill5")
         {
            if(CurrentState == "skill2")
            {
               _currSkill2Time = summonTime;
            }
         }
      }
   }
}

