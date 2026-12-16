package prefabs
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.ZSort;
   import flash.utils.Dictionary;
   import models.GameData;
   import models.managers.ModelManager;
   
   public class BattleItemMan extends PrefabBasic
   {
      
      public function BattleItemMan(param1:ObjectVO)
      {
         super(param1);
         var _loc3_:Dictionary = param1.properties;
         param1.x = param1.getCenter().x;
         param1.y = param1.getCenter().y;
         param1.width = param1.width;
         param1.height = param1.height;
         param1.name = "monster" + param1.name;
         param1.type = "ObjectVo";
         param1.createAtInit = true;
         param1.rotation = 0;
         var _loc8_:int = int(_loc3_.mId);
         _loc3_.active = true;
         _loc3_.body = true;
         _loc3_.bodyType = "dy";
         _loc3_.bres = _loc8_;
         _loc3_.manId = _loc8_;
         _loc3_["direction"] = _loc3_.direction;
         _loc3_.tag = "monster";
         _loc3_["collisionGroup"] = 128;
         _loc3_["sensorGroup"] = 128;
         _loc3_["allowRotation"] = false;
         _loc3_["campId"] = 2;
         var _loc5_:int = int(_loc3_.fixedDirection);
         var _loc10_:int = 11;
         var _loc7_:ResourceVO = ModelManager.getManResVO(_loc8_);
         _loc10_ = _loc7_.resourceType;
         var _loc4_:ManConfigVO = ManModelManager.getIns().getManById(_loc8_);
         var _loc2_:String = _loc4_.name;
         var _loc6_:int = 0;
         if(_loc3_.hasOwnProperty("zSort"))
         {
            _loc6_ = int(_loc3_.zSort);
         }
         var _loc9_:GameObject = ManCreateManager.getIns().Create(null,param1.x,param1.y,_loc3_.direction,_loc8_,128,_loc3_.campId,"monster",_loc10_,Monster1,true,_loc2_,ZSort.getManStartZ() + 100 + _loc6_,null,null,_loc5_,false,false);
         if(_loc4_.isHatredZero == false)
         {
            _loc9_.addTags("man");
         }
         if(GameData.isDebug == false && GameData.uid != 100)
         {
            _loc9_.mouseEnabled = _loc9_.mouseChildren = false;
         }
         _loc9_.monsterBirthVo = null;
         _loc9_.buffTagetType = "3";
      }
   }
}

