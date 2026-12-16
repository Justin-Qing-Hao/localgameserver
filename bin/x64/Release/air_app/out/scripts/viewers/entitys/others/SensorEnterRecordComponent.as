package viewers.entitys.others
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.model.Collision2D;
   
   public class SensorEnterRecordComponent extends ComponentBase
   {
      
      private var _enterMans:Array;
      
      public function SensorEnterRecordComponent()
      {
         super();
      }
      
      public function get enterMans() : Array
      {
         return _enterMans;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._enterMans = [];
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         if(param1.gameObject.Id == this.gameObject.Id)
         {
            if(param1.otherGameObject.tags.indexOf("man") > -1)
            {
               this._enterMans.push(param1.otherGameObject);
            }
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         super.OnSensorExit(param1);
         if(param1.gameObject.Id == this.gameObject.Id)
         {
            if(param1.otherGameObject.tags.indexOf("man") > -1)
            {
               _loc4_ = int(this._enterMans.length);
               _loc3_ = 0;
               while(_loc3_ < _loc4_)
               {
                  _loc2_ = this._enterMans[_loc3_];
                  if(_loc2_.Id == param1.otherGameObject.Id)
                  {
                     this._enterMans.splice(_loc3_,1);
                     break;
                  }
                  _loc3_++;
               }
            }
         }
      }
   }
}

