package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class TriggerLevWorldBoss109 extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var body:IComponent;
      
      private var _cb:Collision2D;
      
      private var _isEnter:Boolean;
      
      private var _regainTime:Number;
      
      private var _char:CharEntity;
      
      private var startTime:Number;
      
      private var cd:Number;
      
      private var wait:Number;
      
      public function TriggerLevWorldBoss109()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = TriggerEntity(this.gameObject.getComponent(TriggerEntity)).objectVo;
         this.show(false);
         this.startTime = this._objectVo.properties.startTime + 1;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.startTime > 0)
         {
            startTime -= param1;
            if(this.startTime < 0)
            {
               this.show(true);
               return;
            }
         }
         if(isNaN(this.cd) == false)
         {
            this.cd -= param1;
            if(this.cd < 0)
            {
               this.cd = NaN;
               this.show(false);
               this.wait = this._objectVo.properties.time_wait;
            }
            return;
         }
         if(isNaN(this.wait) == false)
         {
            this.wait -= param1;
            if(this.wait < 0)
            {
               this.wait = NaN;
               this.show(true);
            }
         }
      }
      
      private function show(param1:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc2_:GameObject = null;
         var _loc3_:Array = this._objectVo.properties.triggerNames.split(";");
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = GameObject.FindGameObjectByName(_loc3_[_loc4_]);
            _loc2_.active = param1;
            _loc4_++;
         }
         if(param1)
         {
            this.cd = this._objectVo.properties.time_cd;
         }
      }
   }
}

