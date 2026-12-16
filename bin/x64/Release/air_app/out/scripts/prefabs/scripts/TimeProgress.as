package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   import models.managers.BattleModelManager;
   import models.vo.GateWayParam;
   
   public class TimeProgress extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var mc:MovieClip;
      
      private var _screenBuff:GameObject;
      
      private var _send:Boolean;
      
      private var gradeArr:Array;
      
      public function TimeProgress()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
         GameFrame.battleModelManager.levelInfo.addTime(this._objectVo.properties.totalTime);
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         if(GameFrame.battleModelManager.levelInfo.time > 0)
         {
            GameFrame.battleModelManager.levelInfo.addTime(-1);
         }
         else
         {
            over();
         }
      }
      
      private function over() : void
      {
         if(_send)
         {
            return;
         }
         _send = true;
         var _loc2_:int = 1;
         var _loc1_:GateWayParam = new GateWayParam(_loc2_,0,null,true);
         _loc1_.otherData = {"win":false};
         ApplicationFacade.getInstance().sendNotification("CMDenterGateway",_loc1_);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         var _loc2_:Number = BattleModelManager.getIns().levelInfo.score;
         _loc2_ /= this._objectVo.properties.totalScore;
         if(_loc2_ > 1)
         {
            _loc2_ = 1;
         }
      }
   }
}

