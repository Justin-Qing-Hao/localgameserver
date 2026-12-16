package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.MathUtils;
   import com.wdcgame.utils.Vector2D;
   import com.wdcgame.utils.ZSort;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import prefabs.ShouMonster;
   
   public class Shoubattle extends ComponentBase
   {
      
      private var startPos:Vector2D;
      
      private var mid:int;
      
      private var interval:Array;
      
      private var campId:int;
      
      private var hwidth:int;
      
      private var hgap:int;
      
      private var vgap:Array;
      
      private var monsterTotal:int;
      
      public function Shoubattle()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc1_:Object = this.gameObject.objectVo.properties;
         var _loc2_:Array = _loc1_.startPos.split(";");
         startPos = Vector2D.weak(_loc2_[0],_loc2_[1]);
         mid = _loc1_.mid;
         campId = _loc1_.campId;
         hgap = _loc1_.hgap;
         monsterTotal = _loc1_.monsterTotal;
         vgap = _loc1_.vgap.split(";");
         hwidth = _loc1_.hwidth;
         interval = _loc1_.interval.split(";");
         var _loc3_:Number = MathUtils.between(this.interval[0],this.interval[1]);
         GameFrame.juggler.delayCall(start,_loc3_);
      }
      
      private function start() : void
      {
         var _loc5_:Array = null;
         var _loc3_:String = null;
         var _loc1_:GameObject = null;
         var _loc11_:ObjectVO = null;
         var _loc2_:int = 0;
         var _loc8_:GameObject = null;
         var _loc9_:Number = NaN;
         var _loc12_:int = 11;
         var _loc4_:ResourceVO = ModelManager.getManResVO(mid);
         _loc12_ = _loc4_.resourceType;
         var _loc13_:Number = startPos.x + hwidth / hgap * BattleModelManager.getIns().getRandom("a") * hgap;
         var _loc10_:Number = startPos.y + MathUtils.between(this.vgap[0],this.vgap[1]);
         var _loc7_:int = 1;
         var _loc6_:GameObject = ManCreateManager.getIns().Create(null,_loc13_,_loc10_,_loc7_,mid,128,campId,"monster",_loc12_,ShouMonster,true,mid.toString(),ZSort.getManStartZ() + 10100,null,this.gameObject.objectVo.properties,0,false);
         _loc6_.addTags("man");
         if(this.gameObject.objectVo.properties.hasOwnProperty("randomNames"))
         {
            _loc5_ = this.gameObject.objectVo.properties.randomNames.split(";");
            _loc3_ = _loc5_[int(_loc5_.length * BattleModelManager.getIns().getRandom("fub"))];
            _loc1_ = GameObject.FindGameObjectByName(_loc3_);
            if(_loc1_)
            {
               _loc11_ = _loc1_.gameObject.objectVo;
               _loc2_ = int(_loc11_.properties.mid);
               _loc13_ = 0;
               _loc10_ = -2000;
               _loc8_ = ManCreateManager.getIns().Create(null,_loc13_,_loc10_,_loc7_,_loc2_,128,campId,"monster",_loc12_,ShouMonster,true,_loc2_.toString(),ZSort.getManStartZ() + 10100,null,_loc11_.properties);
               _loc8_.addTags("man");
               _loc6_.childrensGameObject.push(_loc8_);
               _loc8_.parentGameObject = _loc6_;
            }
         }
         monsterTotal = monsterTotal - 1;
         if(monsterTotal > 0 && GameFrame.battleModelManager.levelInfo.time > 0)
         {
            _loc9_ = MathUtils.between(this.interval[0],this.interval[1]);
            GameFrame.juggler.delayCall(start,_loc9_);
         }
      }
   }
}

