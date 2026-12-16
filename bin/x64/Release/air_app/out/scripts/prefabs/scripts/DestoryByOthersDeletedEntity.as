package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   
   public class DestoryByOthersDeletedEntity extends ComponentBase
   {
      
      private var _closed:Boolean;
      
      private var _otherNames:Array;
      
      public function DestoryByOthersDeletedEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:Array = String(this.gameObject.objectVo.properties["destoryByOthersDeleted"]).split(";");
         _otherNames = _loc1_;
      }
      
      override protected function doIn1Second() : void
      {
         var _loc3_:int = 0;
         var _loc2_:GameObject = null;
         super.doIn1Second();
         var _loc1_:Boolean = true;
         if(_otherNames)
         {
            _loc3_ = 0;
            while(_loc3_ < _otherNames.length)
            {
               _loc2_ = GameObject.FindGameObjectByName(_otherNames[_loc3_]);
               if(_loc2_ && _loc2_.deleted == false)
               {
                  _loc1_ = false;
                  break;
               }
               _loc3_++;
            }
         }
         if(_loc1_)
         {
            if(this._closed == false)
            {
               close();
            }
         }
      }
      
      private function close() : void
      {
         this._closed = true;
         this.gameObject.visible = true;
         this.gameObject.Destroy();
      }
   }
}

