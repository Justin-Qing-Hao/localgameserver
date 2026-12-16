package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.utils.ArrayUtils;
   import com.wdcgame.utils.SimpleTextLog;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E960601 extends MonsterEntity
   {
      
      public function E960601(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function GetChildNum() : int
      {
         var _loc2_:Array = getChildArr();
         return int(_loc2_[0]);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc7_:int = 0;
         var _loc4_:Array = null;
         _loc7_ = 0;
         var _loc6_:int = 0;
         _loc7_ = 0;
         _loc7_ = 0;
         super.ToAttack(param1,param2);
         var _loc5_:Array = getChildArr();
         var _loc3_:int = int(_loc5_[0]);
         SimpleTextLog.getIns().log("ac=" + param1,"num=" + _loc3_);
         if(param1 == "attack1")
         {
            _loc7_ = 0;
            while(_loc7_ < _loc5_[1].length)
            {
               _loc5_[1][_loc7_].ToAttack("skill1");
               _loc7_++;
            }
         }
         if(param1 == "attack2")
         {
            _loc4_ = ArrayUtils.randNum(0,_loc5_[2].length - 1);
            if(_loc4_.length > 2)
            {
               _loc4_.length = 2;
            }
            _loc7_ = 0;
            while(_loc7_ < _loc5_[2].length)
            {
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  if(_loc7_ == _loc4_[_loc6_])
                  {
                     _loc5_[2][_loc7_].ToAttack("skill1");
                  }
                  _loc6_++;
               }
               _loc7_++;
            }
         }
         if(param1 == "attack3")
         {
            _loc7_ = 0;
            while(_loc7_ < _loc5_[1].length)
            {
               _loc5_[1][_loc7_].ToAttack("skill1");
               _loc7_++;
            }
            _loc7_ = 0;
            while(_loc7_ < _loc5_[2].length)
            {
               _loc5_[2][_loc7_].ToAttack("skill1");
               _loc7_++;
            }
         }
      }
      
      private function getChildArr() : Array
      {
         var _loc7_:int = 0;
         var _loc1_:GameObject = null;
         var _loc6_:ManEntity = null;
         var _loc3_:int = 0;
         var _loc4_:Array = [];
         var _loc5_:Array = [];
         var _loc2_:Vector.<GameObject> = GameFrame.battleModelManager.getCamp2();
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc7_];
            if(_loc1_)
            {
               _loc6_ = _loc1_.getComponent(ManEntity) as ManEntity;
               if(_loc6_ && _loc6_.isDie == false && (_loc6_ is E960611 || _loc6_ is E960613))
               {
                  _loc3_++;
                  if(_loc6_ is E960611)
                  {
                     _loc4_.push(_loc6_);
                  }
                  else if(_loc6_ is E960613)
                  {
                     _loc5_.push(_loc6_);
                  }
               }
            }
            _loc7_++;
         }
         return [_loc3_,_loc4_,_loc5_];
      }
   }
}

