package prefabs.scripts
{
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ObjectVO;
   import viewers.container.BattleMapBase;
   
   public class ScriptFunction
   {
      
      public function ScriptFunction()
      {
         super();
      }
      
      public static function hideLayers(param1:ObjectVO) : void
      {
         var _loc6_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:TMXLayer = null;
         if(!BattleMapBase.Ins)
         {
            return;
         }
         if(param1.properties.hasOwnProperty("hideLayers") == false)
         {
            return;
         }
         var _loc4_:Array = String(param1.properties["hideLayers"]).split(";");
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc2_ = BattleMapBase.Ins.map.GetLayerByNames(_loc4_[_loc6_]);
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc5_];
               _loc3_.visible = false;
               _loc5_++;
            }
            _loc6_++;
         }
      }
      
      public static function showLayers(param1:ObjectVO) : void
      {
         var _loc6_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc3_:TMXLayer = null;
         if(!BattleMapBase.Ins)
         {
            return;
         }
         if(param1.properties.hasOwnProperty("showLayers") == false)
         {
            return;
         }
         var _loc4_:Array = String(param1.properties["showLayers"]).split(";");
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc2_ = BattleMapBase.Ins.map.GetLayerByNames(_loc4_[_loc6_]);
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc3_ = _loc2_[_loc5_];
               _loc3_.visible = true;
               _loc5_++;
            }
            _loc6_++;
         }
      }
      
      public static function getLayer(param1:String) : Array
      {
         if(!BattleMapBase.Ins)
         {
            return null;
         }
         return BattleMapBase.Ins.map.GetLayerByNames(param1);
      }
   }
}

