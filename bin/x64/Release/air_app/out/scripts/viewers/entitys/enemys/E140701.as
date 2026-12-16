package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import prefabs.scripts.MonsterEntity;
   
   public class E140701 extends MonsterEntity
   {
      
      private var _skill4:Boolean;
      
      private var _fogGa:GameObject;
      
      private var _fogTime:Number;
      
      public function E140701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:SkillConfigVO = null;
         var _loc2_:String = null;
         var _loc4_:GameObject = null;
         super.doInAdvance(param1);
         if(!this._fogGa && CurrentState == "skill4")
         {
            _loc3_ = this.getSkillByAc("skill4");
            _loc2_ = "1_+skillid=" + _loc3_.id + "_" + "skill4";
            _loc2_ = this.userVo.Id + "_" + _loc2_;
            _loc4_ = GameObject.FindGameObjectByName(_loc2_);
            if(_loc4_)
            {
               _skill4 = true;
               _loc2_ = "雾气触发器";
               _loc4_ = GameObject.FindGameObjectByName(_loc2_);
               if(_loc4_ && _loc4_.canOperate)
               {
                  _fogGa = _loc4_;
                  _fogTime = 0;
                  _loc4_.TriggerIn(this.gameObject);
               }
            }
         }
         if(_fogGa)
         {
            _fogTime += param1;
            if(_fogTime >= 10)
            {
               _fogGa.active = false;
               _fogGa = null;
            }
         }
      }
   }
}

