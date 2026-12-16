package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.IBuff;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import prefabs.scripts.MonsterEntity;
   
   public class E401611 extends MonsterEntity
   {
      
      private var buffTo1Ids:Array;
      
      private var buffTo2Ids:Array;
      
      public function E401611(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function canWalk() : Boolean
      {
         return true;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         try
         {
            buffTo1Ids = this.manConfig.custom.skill3.buffTo1Ids || [];
            buffTo2Ids = this.manConfig.custom.skill3.buffTo2Ids || [];
         }
         catch(error:Error)
         {
            buffTo1Ids = [];
            buffTo2Ids = [];
         }
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         super.toAttack(param1,param2);
         if(CurrentState == "skill3")
         {
            addBuff();
         }
      }
      
      private function addBuff() : void
      {
         var _loc1_:* = null;
         var _loc3_:Vector.<GameObject> = undefined;
         var _loc2_:IBuff = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         _loc5_ = 0;
         _loc3_ = GameObject.FindGameObjectsByCampId(this.userVo.campId);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_].tags.indexOf("man") >= 0)
            {
               if(_loc3_[_loc4_].getComponent(IBuff) != this)
               {
                  _loc2_ = IBuff(_loc3_[_loc4_].getComponent(IBuff));
                  _loc5_ = 0;
                  while(_loc5_ < buffTo1Ids.length)
                  {
                     BuffManager.getIns().createBuffs(buffTo1Ids[_loc5_],this.gameObject,_loc2_);
                     _loc5_++;
                  }
               }
            }
            _loc4_++;
         }
         _loc3_ = GameObject.FindGameObjectsByNoCampIdMan(this.userVo.campId);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = IBuff(_loc3_[_loc4_].getComponent(IBuff));
            _loc5_ = 0;
            while(_loc5_ < buffTo2Ids.length)
            {
               BuffManager.getIns().createBuffs(buffTo2Ids[_loc5_],this.gameObject,_loc2_);
               _loc5_++;
            }
            _loc4_++;
         }
      }
   }
}

