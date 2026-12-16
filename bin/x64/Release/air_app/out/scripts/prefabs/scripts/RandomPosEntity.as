package prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.model.MonsterBirthVO;
   import com.wdcgame.utils.ArrayUtils;
   import flash.geom.Point;
   
   public class RandomPosEntity extends ComponentBase
   {
      
      public function RandomPosEntity()
      {
         super();
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc6_:MonsterBirthVO = null;
         var _loc11_:int = 0;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         super.TriggerIn(param1);
         var _loc8_:Array = this.gameObject.objectVo.properties.dirArr.split(";");
         var _loc3_:Array = this.gameObject.objectVo.properties.conditionObjectNames.split(";");
         var _loc2_:Vector.<Point> = new Vector.<Point>();
         _loc11_ = 0;
         while(_loc11_ < _loc8_.length)
         {
            _loc8_[_loc11_] = int(_loc8_[_loc11_]);
            _loc6_ = ManCreateManager.getIns().getMonsterBirthVo(_loc3_[_loc11_]);
            _loc2_.push(new Point(_loc6_.x,_loc6_.y));
            _loc11_++;
         }
         var _loc7_:Array = [];
         _loc10_ = 0;
         while(_loc10_ < _loc3_.length)
         {
            _loc7_.push(_loc10_);
            _loc10_++;
         }
         _loc7_ = ArrayUtils.randArray(_loc7_);
         _loc9_ = 0;
         while(_loc9_ < _loc8_.length)
         {
            _loc5_ = int(_loc7_[_loc9_]);
            _loc4_ = int(_loc8_[_loc5_]);
            _loc6_ = ManCreateManager.getIns().getMonsterBirthVo(_loc3_[_loc9_]);
            _loc6_.x = _loc2_[_loc5_].x;
            _loc6_.y = _loc2_[_loc5_].y;
            _loc6_.direction = _loc4_;
            if(_loc6_.fixedDirection == 3)
            {
               _loc6_.fixedDirection = _loc4_;
            }
            _loc9_++;
         }
      }
   }
}

