package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   import viewers.container.BattleMapBase;
   
   public class TriggerLev4_3Entity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:IComponent;
      
      private var _cb:Collision2D;
      
      private var _closed:Boolean;
      
      private var _noOpenManMc:MovieClip;
      
      private var _openManMc:MovieClip;
      
      public function TriggerLev4_3Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = TriggerEntity(this.gameObject.getComponent(TriggerEntity)).objectVo;
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         checkconditionObjectNames();
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         _cb = param1;
      }
      
      private function checkconditionObjectNames() : void
      {
         var _loc1_:Array = null;
         var _loc2_:TMXLayer = null;
         if(!_openManMc)
         {
            _loc1_ = String(this._objectVo.properties["conditionObjectNames"]).split(";");
            _loc2_ = BattleMapBase.Ins.map.GetLayerByName(_loc1_[0]);
            _noOpenManMc = _loc2_.getChildAt(0) as MovieClip;
            _loc2_ = BattleMapBase.Ins.map.GetLayerByName(_loc1_[1]);
            _openManMc = _loc2_.getChildAt(0) as MovieClip;
            if(!_openManMc)
            {
               throw new Error("aaa");
            }
         }
         if(GameFrame.battleModelManager.getBossDead())
         {
            if(this._closed == false)
            {
               close();
            }
         }
      }
      
      private function close() : void
      {
         onEnter();
         this._closed = true;
         this.gameObject.Destroy();
      }
      
      private function onEnter() : void
      {
         _openManMc.parent.visible = true;
         _noOpenManMc.parent.visible = false;
         _openManMc.gotoAndPlay(1);
      }
   }
}

