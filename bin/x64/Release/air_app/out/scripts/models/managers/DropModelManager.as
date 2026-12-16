package models.managers
{
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Singleton;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import models.vo.DropVO;
   import models.vo.LevelDropVo;
   
   public class DropModelManager extends Singleton
   {
      
      private var _drops:Object;
      
      private var _level:Dictionary = new Dictionary();
      
      private var _buffs:Array = [];
      
      public function DropModelManager()
      {
         super();
      }
      
      public static function getIns() : DropModelManager
      {
         return Singleton.getIns(DropModelManager);
      }
      
      public function setDrop(param1:Object) : void
      {
         _drops = param1;
      }
      
      public function init() : void
      {
         for(var _loc1_:String in _level)
         {
            _level[_loc1_] = null;
            delete _level[_loc1_];
         }
         _level;
      }
      
      public function buildDropByServerData(param1:Object) : LevelDropVo
      {
         var _loc3_:Array = param1 as Array;
         if(!_loc3_)
         {
            return null;
         }
         return new LevelDropVo(_loc3_);
      }
      
      public function toDrop(param1:*, param2:Number, param3:Vector2D, param4:Point) : void
      {
         var _loc8_:int = 0;
         _loc8_ = 0;
         var _loc7_:DropParamBase = null;
         var _loc5_:Object = {
            "charId":param2,
            "pos":param3,
            "gloPoint":param4
         };
         _loc8_ = 0;
         while(_loc8_ < param1.length)
         {
            param1[_loc8_].monsterId = _loc5_.charId;
            _loc8_++;
         }
         BattleModelManager.getIns().buildDrops(param1);
         var _loc6_:Vector.<DropVO> = BattleModelManager.getIns().getDrop(_loc5_.charId);
         if(_loc6_ && _loc6_.length > 0)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length)
            {
               _loc7_ = new DropParamBase(_loc6_[_loc8_],_loc5_.pos,_loc5_.gloPoint,UserModelManager.getIns().playerUserVo1.userId);
               ApplicationFacade.getInstance().sendNotification("cmdDropItem",_loc7_);
               _loc8_++;
            }
            _loc6_ = null;
         }
      }
   }
}

