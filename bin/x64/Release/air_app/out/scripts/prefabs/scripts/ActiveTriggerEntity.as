package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.phys.RigidBody;
   
   public class ActiveTriggerEntity extends ComponentBase
   {
      
      private var active_bossDead:Array;
      
      private var _moveBody:RigidBody;
      
      private var _movetoY:Number;
      
      private var _moveDir:int;
      
      private var monsterId:int;
      
      private var ga:GameObject;
      
      private var char:CharEntity;
      
      public function ActiveTriggerEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this.gameObject.objectVo.properties.hasOwnProperty("active_bossDead"))
         {
            this.active_bossDead = String(this.gameObject.objectVo.properties.active_bossDead).split(";");
         }
         if(this.gameObject.objectVo.properties.hasOwnProperty("monsterId"))
         {
            monsterId = this.gameObject.objectVo.properties.monsterId;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         if(this.active_bossDead)
         {
            if(monsterId > 0)
            {
               if(!ga)
               {
                  ga = GameFrame.battleModelManager.getEntityByCharId(monsterId);
                  if(ga)
                  {
                     char = ga.getComponent(CharEntity) as CharEntity;
                  }
               }
               if(char && char.userVo.isDie)
               {
                  bossDead();
               }
            }
            else if(GameFrame.battleModelManager.getBossDead())
            {
               bossDead();
            }
         }
      }
      
      private function bossDead() : void
      {
         var _loc2_:int = 0;
         var _loc1_:GameObject = null;
         _loc2_ = 0;
         while(_loc2_ < active_bossDead.length)
         {
            _loc1_ = GameObject.FindGameObjectByName(active_bossDead[_loc2_]);
            if(_loc1_)
            {
               _loc1_.TriggerIn(this.gameObject);
            }
            _loc2_++;
         }
         this.active_bossDead = null;
      }
   }
}

