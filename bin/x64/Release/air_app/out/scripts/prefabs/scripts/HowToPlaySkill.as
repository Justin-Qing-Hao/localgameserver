package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.LevelParam;
   import com.wdcgame.engine.ui.Input;
   import com.wdcgame.tile.model.ObjectVO;
   
   public class HowToPlaySkill extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var pm:int;
      
      public function HowToPlaySkill()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
         if(this._objectVo.properties.hasOwnProperty("pMode") == false)
         {
            this._objectVo.properties["pMode"] = 1;
         }
         pm = this._objectVo.properties["pMode"];
         var _loc2_:LevelParam = GameFrame.battleModelManager.levelInfo;
         if(_loc2_.isP2 == false && pm == 2)
         {
            this.gameObject.Destroy();
            return;
         }
         var _loc3_:int = int(this._objectVo.properties.role);
         var _loc1_:int = 0;
         if(pm == 1)
         {
            _loc1_ = GameFrame.battleModelManager.levelInfo.users[0].charId;
            if(_loc3_ != _loc1_)
            {
               this.gameObject.Destroy();
               return;
            }
         }
         else if(pm == 2)
         {
            _loc1_ = GameFrame.battleModelManager.levelInfo.users[1].charId;
            if(_loc3_ != _loc1_)
            {
               this.gameObject.Destroy();
               return;
            }
         }
         HowToPlaySkill;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.gameObject.active)
         {
            if(pm == 1)
            {
               if(Input.GetKeyDown(89) && pm == 1)
               {
                  this.gameObject.Destroy();
               }
            }
            else if(Input.GetKeyDown(99) && pm == 2)
            {
               this.gameObject.Destroy();
            }
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         if(this.gameObject.active == false)
         {
            this.gameObject.active = true;
         }
      }
   }
}

