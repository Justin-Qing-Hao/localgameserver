package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.tile.model.ObjectLayerVO;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import viewers.container.BattleMapBase;
   
   public class Lv12_11Entity extends ComponentBase
   {
      
      private var param:Object;
      
      public function Lv12_11Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:ObjectVO = null;
         var _loc4_:ObjectVO = null;
         var _loc6_:ObjectVO = null;
         super.Awake();
         SimpleTextLog.getIns().log2("gate1=" + _loc5_);
         var _loc2_:ObjectLayerVO = BattleMapBase.Ins.map.getObjectLayerByName("prefabs");
         param = JSON.parse(this.gameObject.objectVo.properties.param).param;
         var _loc1_:String = param.correctAniName;
         SimpleTextLog.getIns().log2("gate2=" + _loc4_);
         _loc8_ = 1;
         while(_loc8_ <= param.gate.length)
         {
            _loc3_ = GameFrame.battleModelManager.getRandom("lv12_11") * 2;
            _loc7_ = GameFrame.battleModelManager.getRandom("lv12_11_enter") * 2;
            _loc5_ = BattleMapBase.Ins.map.getObjectVo(_loc2_.objects,"入口" + _loc8_);
            _loc4_ = BattleMapBase.Ins.map.getObjectVo(_loc2_.objects,"入口" + (_loc8_ + 1));
            if(_loc5_)
            {
               _loc5_.properties.fadeTime = this.param.fadeTime;
               _loc4_.properties.fadeTime = this.param.fadeTime;
               if(_loc3_ == 0)
               {
                  _loc5_.properties.itemId = param.gateItemId[0];
                  _loc4_.properties.itemId = param.gateItemId[1];
               }
               else
               {
                  _loc5_.properties.itemId = param.gateItemId[1];
                  _loc4_.properties.itemId = param.gateItemId[0];
               }
               _loc6_ = BattleMapBase.Ins.map.getObjectVo(_loc2_.objects,_loc1_ + (_loc8_ + 1) / 2);
               _loc6_.x = _loc5_.x + 100 + Math.random() * (_loc4_.x - _loc5_.x - 100);
               _loc5_.properties.isCorrectEnter = _loc4_.properties.isCorrectEnter = false;
               if(_loc7_ == 0)
               {
                  _loc5_.properties.isCorrectEnter = true;
                  if(_loc3_ == 0)
                  {
                     _loc6_.properties.mcRender = param.ani[0];
                  }
                  else
                  {
                     _loc6_.properties.mcRender = param.ani[1];
                  }
               }
               else if(_loc7_ == 1)
               {
                  _loc4_.properties.isCorrectEnter = true;
                  if(_loc3_ == 0)
                  {
                     _loc6_.properties.mcRender = param.ani[1];
                  }
                  else
                  {
                     _loc6_.properties.mcRender = param.ani[0];
                  }
               }
               SimpleTextLog.getIns().log("gate1.properties.isCorrectEnter=" + _loc5_.properties.isCorrectEnter,"gate2.properties.isCorrectEnter" + _loc4_.properties.isCorrectEnter);
            }
            _loc8_ += 2;
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc3_:ObjectVO = null;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         super.TriggerIn(param1);
         var _loc4_:GameObject = param1 as GameObject;
         if(_loc4_)
         {
            _loc3_ = _loc4_.objectVo;
            if(_loc3_)
            {
               if(_loc3_.type == "Gateway")
               {
                  if(this.gameObject.objectVo.properties.hasOwnProperty("hasEnterGate") == false)
                  {
                     this.gameObject.objectVo.properties.hasEnterGate = [];
                  }
                  this.gameObject.objectVo.properties.hasEnterGate.push(_loc3_.properties.isCorrectEnter);
                  _loc2_ = this.param.gate.length / 2;
                  _loc5_ = 0;
                  while(_loc5_ < this.gameObject.objectVo.properties.hasEnterGate.length)
                  {
                     if(this.gameObject.objectVo.properties.hasEnterGate[_loc5_] == true)
                     {
                        _loc2_--;
                     }
                     _loc5_++;
                  }
                  if(_loc2_ == 0)
                  {
                     _loc3_.properties.allRight = true;
                     _loc3_.properties.screen = this.param.allRightScreen;
                  }
               }
            }
         }
         SimpleTextLog.getIns().log2("this.gameObject.objectVo.properties.hasEnterGate=" + this.gameObject.objectVo.properties.hasEnterGate);
      }
   }
}

