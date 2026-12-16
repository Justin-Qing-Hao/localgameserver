package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class HowToPlay extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      public function HowToPlay()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
         if(this._objectVo.properties.hasOwnProperty("pMode") == false)
         {
         }
         var _loc2_:int = int(this._objectVo.properties["pMode"]);
         var _loc1_:LevelParam = GameFrame.battleModelManager.levelInfo;
         if(_loc1_.isP2 == false && _loc2_ == 2)
         {
            this.gameObject.Destroy();
         }
         else if(_loc1_.isP2 && _loc2_ == 1)
         {
            this.gameObject.Destroy();
         }
         HowToPlaySkill;
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc2_:Number = NaN;
         super.TriggerIn(param1);
         if(this._objectVo.properties.hasOwnProperty("triggerInToDead"))
         {
            if(this._objectVo.properties.triggerInToDead == true)
            {
               _loc2_ = 0;
               if(this._objectVo.properties.hasOwnProperty("triggerDelayTime"))
               {
                  _loc2_ = Number(this._objectVo.properties.triggerDelayTime);
               }
               GameFrame.juggler.delayCall(this.gameObject.Destroy,_loc2_);
            }
         }
      }
   }
}

