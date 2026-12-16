package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.utils.SimpleTextLog;
   
   public class TriggerLev22_2DoorEntity extends ComponentBase
   {
      
      private var doorsArr:Array;
      
      private var hasTrigger:Boolean;
      
      public function TriggerLev22_2DoorEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:String = this.gameObject.objectVo.properties.doors;
         SimpleTextLog.getIns().log2("doors",_loc1_);
         this.doorsArr = _loc1_.split(";");
      }
      
      private function check() : void
      {
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         if(hasTrigger)
         {
            return;
         }
         super.TriggerIn(param1);
         hasTrigger = true;
         delOtherDoor(param1 as GameObject);
      }
      
      private function delOtherDoor(param1:GameObject) : void
      {
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc2_:GameObject = null;
         _loc4_ = 0;
         while(_loc4_ < this.doorsArr.length)
         {
            _loc3_ = this.doorsArr[_loc4_];
            _loc2_ = GameObject.FindGameObjectByName(_loc3_);
            if(_loc2_ && _loc2_.Id != param1.Id)
            {
               _loc2_.Destroy();
            }
            _loc4_++;
         }
      }
   }
}

