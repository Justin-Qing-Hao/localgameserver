package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.prefabs.scripts.ChangeOnOffEntity;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ImageLayerVO;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   import viewers.container.BattleMapBase;
   
   public class TriggerLev15_2_2Entity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var _cb:Collision2D;
      
      private var _isEnter:Boolean;
      
      private var _regainTime:Number;
      
      private var _char:CharEntity;
      
      public function TriggerLev15_2_2Entity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = TriggerEntity(this.gameObject.getComponent(TriggerEntity)).objectVo;
      }
      
      private function onGo() : void
      {
         var _loc6_:String = null;
         var _loc11_:GameObject = null;
         var _loc12_:Array = null;
         var _loc5_:int = 0;
         var _loc14_:int = 0;
         var _loc9_:Array = null;
         var _loc4_:int = 0;
         var _loc10_:TMXLayer = null;
         _loc14_ = 0;
         _loc9_ = null;
         _loc4_ = 0;
         _loc10_ = null;
         var _loc8_:MovieClip = null;
         _loc12_ = null;
         _loc5_ = 0;
         var _loc2_:Number = NaN;
         _loc12_ = null;
         _loc5_ = 0;
         this._isEnter = true;
         var _loc1_:Array = [];
         var _loc13_:Array = [];
         var _loc3_:Array = String(this._objectVo.properties.hideLayers).split(";");
         _loc14_ = 0;
         while(_loc14_ < _loc3_.length)
         {
            _loc9_ = BattleMapBase.Ins.map.GetLayerByNames(_loc3_[_loc14_]);
            _loc4_ = 0;
            while(_loc4_ < _loc9_.length)
            {
               _loc10_ = _loc9_[_loc4_];
               _loc10_.visible = false;
               _loc4_++;
            }
            _loc14_++;
         }
         var _loc7_:Array = String(this._objectVo.properties.showLayers).split(";");
         _loc14_ = 0;
         while(_loc14_ < _loc7_.length)
         {
            _loc9_ = BattleMapBase.Ins.map.GetLayerByNames(_loc7_[_loc14_]);
            _loc4_ = 0;
            while(_loc4_ < _loc9_.length)
            {
               _loc10_ = _loc9_[_loc4_];
               _loc10_.visible = true;
               _loc8_ = ImageLayerVO(_loc10_.layerVo).displayObject as MovieClip;
               if(_loc8_)
               {
                  _loc8_.gotoAndPlay(1);
               }
               _loc4_++;
            }
            _loc14_++;
         }
         if(this._objectVo.properties.hasOwnProperty("triggerNames"))
         {
            _loc12_ = this._objectVo.properties["triggerNames"].split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc12_.length)
            {
               _loc6_ = _loc12_[_loc5_];
               _loc11_ = GameObject.FindGameObjectByName(_loc6_);
               _loc2_ = Number(this._objectVo.properties.delayTrigger);
               if(isNaN(_loc2_))
               {
                  _loc2_ = 0;
               }
               GameFrame.juggler.delayCall(_loc11_.TriggerIn,_loc2_,this.gameObject);
               _loc5_++;
            }
         }
         if(this._objectVo.properties.hasOwnProperty("deleteOnTrigger"))
         {
            _loc12_ = this._objectVo.properties["deleteOnTrigger"].split(";");
            _loc5_ = 0;
            while(_loc5_ < _loc12_.length)
            {
               _loc6_ = _loc12_[_loc5_];
               _loc11_ = GameObject.FindGameObjectByName(_loc6_);
               if(_loc11_)
               {
                  _loc11_.FlagDelete();
               }
               _loc5_++;
            }
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         if(!this._isEnter)
         {
            checkconditionObjectNames();
         }
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         super.OnSensorEnter(param1);
         _cb = param1;
      }
      
      private function checkconditionObjectNames() : void
      {
         var _loc7_:int = 0;
         var _loc3_:GameObject = null;
         var _loc6_:ChangeOnOffEntity = null;
         var _loc1_:Boolean = false;
         var _loc4_:int = 0;
         var _loc2_:Array = String(this._objectVo.properties["conditionObjectNames"]).split(";");
         var _loc5_:Array = String(this._objectVo.properties["completeObjectNames"]).split(";");
         var _loc8_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc3_ = GameObject.FindGameObjectByName(_loc2_[_loc7_]);
            _loc6_ = _loc3_.getComponent(ChangeOnOffEntity) as ChangeOnOffEntity;
            if(!_loc6_)
            {
               break;
            }
            if(_loc6_.getComplete())
            {
               _loc8_.push(_loc2_[_loc7_]);
            }
            _loc7_++;
         }
         if(_loc8_.length == _loc5_.length)
         {
            _loc1_ = true;
            _loc4_ = 0;
            while(_loc4_ < _loc8_.length)
            {
               if(_loc5_.indexOf(_loc8_[_loc4_]) == -1)
               {
                  _loc1_ = false;
                  return;
               }
               _loc4_++;
            }
            this.onGo();
            return;
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         super.OnSensorExit(param1);
         _cb = null;
      }
   }
}

