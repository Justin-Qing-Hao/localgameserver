package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import models.managers.BattleModelManager;
   
   public class ClearMonsterAfterBossDeadEntity extends ComponentBase
   {
      
      private var _closed:Boolean;
      
      private var _monsterId:int = 0;
      
      private var char:CharEntity;
      
      private var ga:GameObject;
      
      private var _campId:int;
      
      public function ClearMonsterAfterBossDeadEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         if(this.gameObject.objectVo.properties.hasOwnProperty("monsterId"))
         {
            _monsterId = this.gameObject.objectVo.properties.monsterId;
         }
         _campId = 2;
         if(this.gameObject.objectVo.properties.hasOwnProperty("campId"))
         {
            _campId = this.gameObject.objectVo.properties.campId;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         doIn1Second();
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         if(!ga)
         {
            ga = GameFrame.battleModelManager.getEntityByCharId(_monsterId);
            if(ga)
            {
               char = ga.getComponent(CharEntity) as CharEntity;
            }
         }
         if(_monsterId > 0)
         {
            if(char && char.userVo.isDie)
            {
               if(this._closed == false)
               {
                  close();
               }
            }
         }
         else if(GameFrame.battleModelManager.getBossDead())
         {
            if(this._closed == false)
            {
               close();
            }
         }
      }
      
      private function close() : void
      {
         var _loc1_:Vector.<GameObject> = undefined;
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         var _loc2_:CharEntity = null;
         this._closed = true;
         if(_campId == 2)
         {
            _loc1_ = BattleModelManager.getIns().getCamp2();
         }
         else if(_campId == 3)
         {
            _loc1_ = BattleModelManager.getIns().getManMeCamp(_campId);
         }
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            _loc3_ = _loc1_[_loc4_];
            if(_loc3_)
            {
               _loc2_ = _loc3_.getComponent(CharEntity) as CharEntity;
               if(_loc2_)
               {
                  _loc2_.userVo.SetHp(0);
               }
            }
            _loc4_++;
         }
         ScriptFunction.hideLayers(this.gameObject.objectVo);
         ScriptFunction.showLayers(this.gameObject.objectVo);
         this.gameObject.visible = true;
         this.gameObject.Destroy();
      }
   }
}

