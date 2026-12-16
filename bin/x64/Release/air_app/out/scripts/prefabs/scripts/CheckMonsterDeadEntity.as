package prefabs.scripts
{
   import com.wdcgame.engine.animation.Animator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   
   public class CheckMonsterDeadEntity extends ComponentBase
   {
      
      private var _objectVo:ObjectVO;
      
      private var points:Array;
      
      public function CheckMonsterDeadEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this._objectVo = this.gameObject.objectVo;
         this._objectVo;
         this.points = String(this._objectVo.properties.mids).split(";");
      }
      
      override protected function doIn1Second() : void
      {
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc14_:Array = null;
         var _loc9_:String = null;
         var _loc13_:GameObject = null;
         var _loc10_:String = null;
         var _loc4_:Array = null;
         _loc7_ = 0;
         var _loc11_:Array = null;
         _loc9_ = null;
         var _loc15_:Number = NaN;
         _loc13_ = null;
         _loc10_ = null;
         _loc4_ = null;
         _loc7_ = 0;
         _loc9_ = null;
         _loc13_ = null;
         var _loc16_:Array = null;
         var _loc6_:int = 0;
         var _loc12_:String = null;
         var _loc8_:Array = null;
         _loc13_ = null;
         var _loc1_:Animator = null;
         _loc16_ = null;
         _loc6_ = 0;
         _loc12_ = null;
         _loc8_ = null;
         _loc13_ = null;
         var _loc3_:CharEntity = null;
         var _loc17_:Array = null;
         _loc9_ = null;
         _loc13_ = null;
         super.doIn1Second();
         var _loc2_:Boolean = false;
         _loc5_ = 0;
         while(_loc5_ < this.points.length)
         {
            if(GameFrame.battleModelManager.getMonsterIsDeadById(this.points[_loc5_]))
            {
               this.points.splice(_loc5_,1);
               break;
            }
            _loc5_++;
         }
         if(this.points.length == 0)
         {
            _loc2_ = true;
         }
         if(_loc2_)
         {
            _loc7_ = 0;
            if(this._objectVo.properties.hasOwnProperty("triggerNames"))
            {
               _loc14_ = this._objectVo.properties["triggerNames"].split(";");
               _loc7_ = 0;
               while(_loc7_ < _loc14_.length)
               {
                  _loc9_ = _loc14_[_loc7_];
                  _loc13_ = GameObject.FindGameObjectByName(_loc9_);
                  if(_loc13_)
                  {
                     _loc13_.TriggerIn(this.gameObject);
                  }
                  _loc7_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("onDeleteDelayTriggerNames"))
            {
               _loc10_ = this._objectVo.properties.onDeleteDelayTriggerNames;
               _loc4_ = _loc10_.split(";");
               _loc7_ = 0;
               while(_loc7_ < _loc4_.length)
               {
                  _loc11_ = _loc4_[_loc7_].split("-");
                  _loc9_ = _loc11_[0];
                  _loc15_ = Number(_loc11_[1]);
                  _loc13_ = GameObject.FindGameObjectByName(_loc9_);
                  GameFrame.juggler.delayCall(_loc13_.TriggerIn,_loc15_,this.gameObject);
                  _loc7_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("onDeleteDelotherNames"))
            {
               _loc10_ = this._objectVo.properties.onDeleteDelotherNames;
               _loc4_ = _loc10_.split(";");
               _loc7_ = 0;
               while(_loc7_ < _loc4_.length)
               {
                  _loc9_ = _loc4_[_loc7_];
                  _loc13_ = GameObject.FindGameObjectByName(_loc9_);
                  if(_loc13_)
                  {
                     _loc13_.Destroy();
                  }
                  else
                  {
                     SimpleTextLog.getIns().log2("onDeleteDelotherNames找不到=" + _loc9_);
                  }
                  _loc7_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("triggerNamesToPlay"))
            {
               _loc16_ = this._objectVo.properties.triggerNamesToPlay.split(";");
               _loc6_ = 0;
               while(_loc6_ < _loc16_.length)
               {
                  _loc12_ = _loc16_[_loc6_];
                  _loc8_ = _loc12_.split("-");
                  _loc13_ = GameObject.FindGameObjectByName(_loc8_[0]);
                  if(_loc13_)
                  {
                     _loc1_ = _loc13_.getComponent(Animator) as Animator;
                     if(_loc1_)
                     {
                        _loc1_.Play(_loc8_[1]);
                     }
                  }
                  _loc6_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("triggerNamesToPlayAc"))
            {
               _loc16_ = this._objectVo.properties.triggerNamesToPlayAc.split(";");
               _loc6_ = 0;
               while(_loc6_ < _loc16_.length)
               {
                  _loc12_ = _loc16_[_loc6_];
                  _loc8_ = _loc12_.split("-");
                  _loc13_ = GameObject.FindGameObjectByName(_loc8_[0]);
                  if(_loc13_)
                  {
                     _loc3_ = _loc13_.getComponent(CharEntity) as CharEntity;
                     if(_loc3_)
                     {
                        _loc3_.ToPlay(_loc8_[1]);
                     }
                  }
                  _loc6_++;
               }
            }
            if(this._objectVo.properties.hasOwnProperty("activeNames"))
            {
               _loc17_ = this._objectVo.properties["activeNames"].split(";");
               _loc7_ = 0;
               while(_loc7_ < _loc17_.length)
               {
                  _loc9_ = _loc17_[_loc7_];
                  _loc13_ = GameObject.FindGameObjectByName(_loc9_);
                  if(_loc13_)
                  {
                     _loc13_.active = !_loc13_.active;
                  }
                  _loc7_++;
               }
            }
            ScriptFunction.showLayers(this._objectVo);
            ScriptFunction.hideLayers(this._objectVo);
            if(this._objectVo.properties.hasOwnProperty("StageClearCmd"))
            {
               if(this._objectVo.properties.StageClearCmd)
               {
                  ApplicationFacade.getInstance().sendNotification("cmdStageClear",null);
               }
            }
            if(this._objectVo.properties.deleteAfterEnter)
            {
               this.gameObject.Destroy();
            }
         }
      }
   }
}

