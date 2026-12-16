package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import viewers.container.BattleMapBase;
   
   public class CheckMonsterBirthDeadEntity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var points:Array;
      
      public function CheckMonsterBirthDeadEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
         this._objectVo;
         this.points = String(this._objectVo.properties.points).split(";");
      }
      
      override protected function doIn1Second() : void
      {
         var _loc9_:int = 0;
         var _loc18_:Array = null;
         var _loc11_:String = null;
         var _loc17_:GameObject = null;
         var _loc12_:String = null;
         var _loc5_:Array = null;
         _loc9_ = 0;
         var _loc13_:Array = null;
         _loc11_ = null;
         var _loc19_:Number = NaN;
         _loc17_ = null;
         _loc12_ = null;
         _loc5_ = null;
         _loc9_ = 0;
         _loc11_ = null;
         _loc17_ = null;
         var _loc20_:Array = null;
         var _loc8_:int = 0;
         var _loc14_:String = null;
         var _loc10_:Array = null;
         _loc17_ = null;
         var _loc1_:Animator = null;
         _loc20_ = null;
         _loc8_ = 0;
         _loc14_ = null;
         _loc10_ = null;
         _loc17_ = null;
         var _loc3_:CharEntity = null;
         var _loc21_:Array = null;
         _loc11_ = null;
         _loc17_ = null;
         var _loc7_:Array = null;
         var _loc22_:int = 0;
         var _loc16_:String = null;
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc15_:TMXLayer = null;
         super.doIn1Second();
         var _loc2_:Boolean = ManCreateManager.getIns().checkPointAllDead(this.points);
         if(_loc2_)
         {
            _loc9_ = 0;
            if(this._objectVo.properties.hasOwnProperty("triggerNames"))
            {
               _loc18_ = this._objectVo.properties["triggerNames"].split(";");
               _loc9_ = 0;
               while(_loc9_ < _loc18_.length)
               {
                  _loc11_ = _loc18_[_loc9_];
                  _loc17_ = GameObject.FindGameObjectByName(_loc11_);
                  if(_loc17_)
                  {
                     _loc17_.TriggerIn(this.gameObject);
                  }
                  _loc9_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("onDeleteDelayTriggerNames"))
            {
               _loc12_ = this._objectVo.properties.onDeleteDelayTriggerNames;
               _loc5_ = _loc12_.split(";");
               _loc9_ = 0;
               while(_loc9_ < _loc5_.length)
               {
                  _loc13_ = _loc5_[_loc9_].split("-");
                  _loc11_ = _loc13_[0];
                  _loc19_ = Number(_loc13_[1]);
                  _loc17_ = GameObject.FindGameObjectByName(_loc11_);
                  GameFrame.juggler.delayCall(_loc17_.TriggerIn,_loc19_,this.gameObject);
                  _loc9_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("onDeleteDelotherNames"))
            {
               _loc12_ = this._objectVo.properties.onDeleteDelotherNames;
               _loc5_ = _loc12_.split(";");
               _loc9_ = 0;
               while(_loc9_ < _loc5_.length)
               {
                  _loc11_ = _loc5_[_loc9_];
                  _loc17_ = GameObject.FindGameObjectByName(_loc11_);
                  if(_loc17_)
                  {
                     _loc17_.Destroy();
                  }
                  else
                  {
                     SimpleTextLog.getIns().log2("onDeleteDelotherNames找不到=" + _loc11_);
                  }
                  _loc9_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("triggerNamesToPlay"))
            {
               _loc20_ = this._objectVo.properties.triggerNamesToPlay.split(";");
               _loc8_ = 0;
               while(_loc8_ < _loc20_.length)
               {
                  _loc14_ = _loc20_[_loc8_];
                  _loc10_ = _loc14_.split("-");
                  _loc17_ = GameObject.FindGameObjectByName(_loc10_[0]);
                  if(_loc17_)
                  {
                     _loc1_ = _loc17_.getComponent(Animator) as Animator;
                     if(_loc1_)
                     {
                        _loc1_.Play(_loc10_[1]);
                     }
                  }
                  _loc8_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("triggerNamesToPlayAc"))
            {
               _loc20_ = this._objectVo.properties.triggerNamesToPlayAc.split(";");
               _loc8_ = 0;
               while(_loc8_ < _loc20_.length)
               {
                  _loc14_ = _loc20_[_loc8_];
                  _loc10_ = _loc14_.split("-");
                  _loc17_ = GameObject.FindGameObjectByName(_loc10_[0]);
                  if(_loc17_)
                  {
                     _loc3_ = _loc17_.getComponent(CharEntity) as CharEntity;
                     if(_loc3_)
                     {
                        _loc3_.ToPlay(_loc10_[1]);
                     }
                  }
                  _loc8_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("activeNames"))
            {
               _loc21_ = this._objectVo.properties["activeNames"].split(";");
               _loc9_ = 0;
               while(_loc9_ < _loc21_.length)
               {
                  _loc11_ = _loc21_[_loc9_];
                  _loc17_ = GameObject.FindGameObjectByName(_loc11_);
                  if(_loc17_)
                  {
                     _loc17_.active = !_loc17_.active;
                  }
                  _loc9_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("bgs"))
            {
               _loc7_ = this._objectVo.properties.bgs.split(";");
               _loc22_ = 0;
               while(_loc22_ < _loc7_.length)
               {
                  _loc16_ = _loc7_[_loc22_];
                  _loc4_ = BattleMapBase.Ins.map.GetLayerByNames(_loc16_);
                  _loc6_ = 0;
                  while(_loc6_ < _loc4_.length)
                  {
                     _loc15_ = _loc4_[_loc6_];
                     if(_loc15_)
                     {
                        _loc15_.destroy();
                     }
                     _loc6_++;
                  }
                  _loc22_++;
               }
            }
            ScriptFunction.showLayers(this._objectVo);
            ScriptFunction.hideLayers(this._objectVo);
            if(this._objectVo.properties.deleteAfterEnter)
            {
               this.gameObject.Destroy();
            }
         }
      }
   }
}

