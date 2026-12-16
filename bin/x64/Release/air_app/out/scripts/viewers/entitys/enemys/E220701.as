package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.MonsterEntity;
   
   public class E220701 extends MonsterEntity
   {
      
      private var skill5Obj:Object;
      
      private var _currSkill5Time:Number = 0;
      
      public function E220701(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc3_:Vector.<SkillParam> = undefined;
         var _loc4_:Object = null;
         super.ToAttack(param1,param2);
         if(CurrentState == "skill5")
         {
            _currSkill5Time = 0;
            _loc3_ = SkillProxy.BuildSKillParam(this.getSkillByAc(param1));
            if(this.getSkillByAc(param1))
            {
               _loc4_ = this.getSkillByAc(param1).custom;
               if(!_loc4_)
               {
                  return;
               }
               this.skill5Obj = _loc4_;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(skill5Obj && skill5Obj.checkBuffTime > 0)
         {
            this._currSkill5Time += param1;
            if(this._currSkill5Time >= skill5Obj.checkBuffTime)
            {
               this._currSkill5Time -= skill5Obj.checkBuffTime;
               checkBuff();
            }
         }
      }
      
      private function checkBuff() : void
      {
         var _loc2_:* = null;
         var _loc8_:Vector.<GameObject> = undefined;
         var _loc4_:CharEntity = null;
         var _loc6_:BuffVO = null;
         var _loc7_:SkillConfigVO = null;
         var _loc3_:Vector.<SkillParam> = undefined;
         var _loc5_:SkillParam = null;
         var _loc1_:Vector2D = null;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         _loc8_ = GameObject.FindGameObjectsByNoCampId(this.userVo.campId);
         _loc9_ = 0;
         while(_loc9_ < _loc8_.length)
         {
            if(_loc8_[_loc9_].tags.indexOf("man") >= 0)
            {
               _loc4_ = _loc8_[_loc9_].getComponent(CharEntity) as CharEntity;
               if(_loc4_)
               {
                  _loc6_ = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc4_,this.skill5Obj.checkBuffId);
                  if(_loc6_)
                  {
                     _loc7_ = SkillModelManager.getIns().getSkillConfigVOByID(this.skill5Obj.skillId);
                     _loc3_ = SkillProxy.BuildSKillParam(_loc7_);
                     _loc7_.custom2 = {};
                     _loc10_ = 0;
                     while(_loc10_ < _loc3_.length)
                     {
                        _loc5_ = _loc3_[_loc10_];
                        _loc1_ = _loc4_.GetPosition().clone();
                        releaseSkillParam(_loc5_,_loc1_,this.GetDirection());
                        _loc10_++;
                     }
                  }
               }
            }
            _loc9_++;
         }
      }
   }
}

