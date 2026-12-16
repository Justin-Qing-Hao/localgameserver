package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import models.managers.BattleModelManager;
   import viewers.entitys.enemys.E120601;
   
   public class Lev12_2_aTriggerEntity extends ComponentBase
   {
      
      private var _mid1s:Array;
      
      private var _monster1:Vector.<CharEntity>;
      
      private var mid1HurtSkillId:Array;
      
      public function Lev12_2_aTriggerEntity()
      {
         super();
         _monster1 = new Vector.<CharEntity>();
      }
      
      override public function Awake() : void
      {
         var _loc1_:int = 0;
         super.Awake();
         _mid1s = String(this.gameObject.objectVo.properties.mid1).split(";");
         if(String(this.gameObject.objectVo.properties.mid1HurtSkillId) != "")
         {
            this.mid1HurtSkillId = String(this.gameObject.objectVo.properties.mid1HurtSkillId).split(";");
         }
         if(this.mid1HurtSkillId)
         {
            _loc1_ = 0;
            while(_loc1_ < mid1HurtSkillId.length)
            {
               mid1HurtSkillId[_loc1_] = int(mid1HurtSkillId[_loc1_]);
               _loc1_++;
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:Vector.<CharEntity> = undefined;
         var _loc6_:int = 0;
         var _loc3_:CharEntity = null;
         _loc6_ = 0;
         var _loc4_:GameObject = null;
         var _loc5_:E120601 = null;
         super.doInAdvance(param1);
         _loc2_ = GameFrame.battleModelManager.getEntitysByCharId(_mid1s[0]);
         if(_loc2_.length > 0)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc2_.length)
            {
               if(_monster1.indexOf(_loc2_[_loc6_]) < 0)
               {
                  _loc2_[_loc6_].canHurtSkillIds = this.mid1HurtSkillId;
                  _monster1.push(_loc2_[_loc6_]);
               }
               _loc6_++;
            }
            _loc2_.length = 0;
         }
         if(_monster1)
         {
            _loc6_ = 0;
            _loc6_ = 0;
            while(_loc6_ < _monster1.length)
            {
               _loc3_ = _monster1[_loc6_];
               if(_loc3_.gameObject.deleted && _loc3_.userVo && _loc3_.userVo.isDie)
               {
                  _monster1.splice(_loc6_,1);
                  _loc4_ = BattleModelManager.getIns().getEntityByCharId(this.gameObject.objectVo.properties.mid3);
                  if(_loc4_)
                  {
                     _loc5_ = _loc4_.getComponent(CharEntity) as E120601;
                     _loc5_.TOAttack();
                  }
                  break;
               }
               _loc6_++;
            }
         }
      }
   }
}

