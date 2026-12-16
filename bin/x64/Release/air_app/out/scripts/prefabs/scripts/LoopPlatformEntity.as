package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Vector2D;
   
   public class LoopPlatformEntity extends ComponentBase
   {
      
      private var moveTimes:Array;
      
      private var targetsXY:Array;
      
      private var _properties:Object;
      
      private var objectVo:ObjectVO;
      
      public function LoopPlatformEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc1_:int = 0;
         super.Awake();
         this.moveTimes = this.gameObject.objectVo.properties.moveTimes.split(",");
         this.targetsXY = this.gameObject.objectVo.properties.targetsXY.split(";");
         _loc1_ = 0;
         while(_loc1_ < this.targetsXY.length)
         {
            this.targetsXY[_loc1_] = this.targetsXY[_loc1_].split(",");
            _loc1_++;
         }
         objectVo = this.gameObject.objectVo;
      }
      
      override public function SendMessage(param1:String, param2:Object) : void
      {
         var _loc3_:Vector2D = null;
         super.SendMessage(param1,param2);
         if(param1 == "movend")
         {
            this.moveTimes.push(Number(moveTimes.shift()));
            this.targetsXY.push(this.targetsXY.shift());
            this._properties = param2[0];
            _loc3_ = param2[1];
            param2[0].moveTime = moveTimes[0];
            this.targetsXY[0][0] = Number(this.targetsXY[0][0]);
            this.targetsXY[0][1] = Number(this.targetsXY[0][1]);
            _loc3_.setXY(this.targetsXY[0][0] + objectVo.width / 2,this.targetsXY[0][1] + objectVo.height / 2);
         }
      }
   }
}

