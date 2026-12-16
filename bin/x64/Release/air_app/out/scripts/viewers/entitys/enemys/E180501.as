package viewers.entitys.enemys
{
   import com.wdcgame.engine.ai.actions.AIBasic;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.AIControl;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E180501 extends MonsterEntity
   {
      
      private var buff1:BuffVO;
      
      private var cfg:Object;
      
      private var time4:Number;
      
      private var currFlower:IComponent;
      
      public function E180501(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         cfg = this.manConfig.custom;
         if(!cfg)
         {
            cfg = {};
            cfg.leftMonsterId = 180901;
            cfg.rightMonsterId = 181001;
            cfg.flowerMonsterId = 181101;
            cfg.flowerDeadToAct = "attack4";
            cfg.buff1 = 53000201;
            cfg.buff2 = 8042701;
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc3_:GameObject = null;
         var _loc6_:ManEntity = null;
         var _loc4_:GameObject = null;
         var _loc5_:ManEntity = null;
         super.ToAttack(param1,param2);
         if(CurrentState == "skill3")
         {
            _loc3_ = GameFrame.battleModelManager.getEntityByCharId(cfg.leftMonsterId);
            if(_loc3_)
            {
               _loc6_ = _loc3_.getComponent(ManEntity) as ManEntity;
               if(_loc6_)
               {
                  _loc6_.ToAttack(param1);
               }
            }
         }
         else if(CurrentState == "attack3")
         {
            _loc4_ = GameFrame.battleModelManager.getEntityByCharId(cfg.rightMonsterId);
            if(_loc4_)
            {
               _loc5_ = _loc4_.getComponent(ManEntity) as ManEntity;
               if(_loc5_)
               {
                  _loc5_.ToAttack(param1);
               }
            }
         }
         if(this.CurrentState == "skill4")
         {
            this.time4 = 0.5;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:GameObject = null;
         var _loc3_:AIBasic = null;
         super.doInAdvance(param1);
         if(CurrentState == "skill4")
         {
            this.time4 -= param1;
            if(this.time4 <= 0)
            {
               _loc2_ = GameFrame.battleModelManager.getEntityByCharId(cfg.flowerMonsterId);
               if(!this.currFlower)
               {
                  this.currFlower = _loc2_.getComponent(CharEntity) as CharEntity;
               }
            }
         }
         if(this.currFlower && this.currFlower.isDie)
         {
            this.currFlower = null;
            _loc3_ = AIControl(this.gameObject.getComponent(AIControl)).ai;
            if(_loc3_)
            {
               _loc3_.stop();
            }
            this.ToIdle();
            this.ToAttack(this.cfg.flowerDeadToAct);
         }
         var _loc4_:BuffVO = BuffManager.getIns().getEntityBuffByBuffConfigId(this,cfg.buff1);
         if(_loc4_ && !this.buff1)
         {
            this.buff1 = _loc4_;
         }
         else if(!_loc4_ && this.buff1)
         {
            this.buff1 = null;
            BuffManager.getIns().createBuffs(cfg.buff2,this,this);
         }
      }
   }
}

