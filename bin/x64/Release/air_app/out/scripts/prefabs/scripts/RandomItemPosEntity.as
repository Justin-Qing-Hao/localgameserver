package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.utils.MathUtils;
   
   public class RandomItemPosEntity extends ComponentBase
   {
      
      public function RandomItemPosEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc5_:* = null;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:GameObject = null;
         var _loc6_:Array = null;
         _loc6_ = null;
         super.Awake();
         var _loc2_:Array = this.gameObject.objectVo.properties.itemNames.split(";");
         var _loc1_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc6_ = _loc2_[_loc8_].split(",");
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length)
            {
               _loc4_ = GameObject.FindGameObjectByName(_loc6_[_loc7_]);
               if(_loc4_)
               {
                  _loc1_.push(_loc4_.Position.clone());
                  break;
               }
               _loc7_++;
            }
            _loc8_++;
         }
         var _loc3_:Array = MathUtils.randNum(0,_loc2_.length - 1);
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc6_ = _loc2_[_loc8_].split(",");
            _loc7_ = 0;
            while(_loc7_ < _loc6_.length)
            {
               _loc4_ = GameObject.FindGameObjectByName(_loc6_[_loc7_]);
               if(_loc4_)
               {
                  _loc4_.setPositionXY(_loc1_[_loc3_[_loc8_]].x,_loc1_[_loc3_[_loc8_]].y);
               }
               _loc7_++;
            }
            _loc8_++;
         }
      }
   }
}

