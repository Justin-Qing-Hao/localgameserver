package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   
   public class Lev14_3aTriggerEntity extends ComponentBase
   {
      
      private var mids:Array;
      
      private var _mans:Array;
      
      private var _cd:Number = 0;
      
      public function Lev14_3aTriggerEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _mans = [];
         mids = this.gameObject.objectVo.properties.mids.split(";");
         mids;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Vector.<CharEntity> = undefined;
         var _loc4_:int = 0;
         var _loc2_:GameObject = null;
         var _loc11_:Boolean = false;
         var _loc5_:int = 0;
         var _loc3_:ManEntity = null;
         _loc5_ = 0;
         _loc3_ = null;
         var _loc12_:Array = null;
         var _loc13_:int = 0;
         var _loc6_:GameObject = null;
         var _loc8_:Array = null;
         _loc13_ = 0;
         _loc6_ = null;
         _loc5_ = 0;
         _loc3_ = null;
         _loc12_ = null;
         _loc13_ = 0;
         _loc6_ = null;
         _loc8_ = null;
         _loc13_ = 0;
         _loc6_ = null;
         _loc5_ = 0;
         _loc3_ = null;
         super.doInAdvance(param1);
         if(mids && mids.length > 0)
         {
            _loc7_ = 0;
            while(_loc7_ < mids.length)
            {
               _loc9_ = int(mids[_loc7_]);
               _loc10_ = GameFrame.battleModelManager.getEntitysByCharId(_loc9_);
               _loc4_ = 0;
               while(_loc4_ < _loc10_.length)
               {
                  _loc2_ = _loc10_[_loc4_].gameObject;
                  if(_loc2_ && _mans.indexOf(_loc2_) < 0)
                  {
                     mids.splice(_loc7_,1);
                     _mans.push(_loc2_);
                     break;
                  }
                  _loc4_++;
               }
               _loc7_++;
            }
         }
         if(this._mans && this._mans.length > 0)
         {
            _loc11_ = true;
            _loc5_ = 0;
            while(_loc5_ < this._mans.length)
            {
               _loc3_ = this._mans[_loc5_].getComponent(ManEntity) as ManEntity;
               if(_loc3_ && _loc3_.CurrentState != "dead1")
               {
                  _loc11_ = false;
                  break;
               }
               _loc5_++;
            }
            if(_loc11_)
            {
               _loc5_ = 0;
               while(_loc5_ < this._mans.length)
               {
                  _loc3_ = this._mans[_loc5_].getComponent(ManEntity) as ManEntity;
                  _loc3_.isDie = false;
                  _loc3_.ToAttack("skill1");
                  _loc3_.isDie = true;
                  _loc5_++;
               }
               _loc12_ = this.gameObject.objectVo.properties.skillTriggerNames.split(";");
               _loc13_ = 0;
               while(_loc13_ < _loc12_.length)
               {
                  _loc6_ = GameObject.FindGameObjectByName(_loc12_[_loc13_]);
                  if(_loc6_)
                  {
                     _loc6_.TriggerIn(this.gameObject);
                  }
                  _loc13_++;
               }
               _loc8_ = this.gameObject.objectVo.properties.skillTriggerActivefalse.split(";");
               _loc13_ = 0;
               while(_loc13_ < _loc8_.length)
               {
                  _loc6_ = GameObject.FindGameObjectByName(_loc8_[_loc13_]);
                  if(_loc6_)
                  {
                     _loc6_.active = false;
                     _loc6_.canOperate = false;
                  }
                  _loc13_++;
               }
            }
            _loc11_ = true;
            _loc5_ = 0;
            while(_loc5_ < this._mans.length)
            {
               _loc3_ = this._mans[_loc5_].getComponent(ManEntity) as ManEntity;
               if(_loc3_ && _loc3_.CurrentState != "cd1")
               {
                  _loc11_ = false;
                  break;
               }
               _loc5_++;
            }
            if(_loc11_)
            {
               _loc12_ = this.gameObject.objectVo.properties.skillTriggerNames.split(";");
               _loc13_ = 0;
               while(_loc13_ < _loc12_.length)
               {
                  _loc6_ = GameObject.FindGameObjectByName(_loc12_[_loc13_]);
                  if(_loc6_)
                  {
                     _loc6_.TriggerOut(this.gameObject);
                  }
                  _loc13_++;
               }
               _loc8_ = this.gameObject.objectVo.properties.skillTriggerActivefalse.split(";");
               _loc13_ = 0;
               while(_loc13_ < _loc8_.length)
               {
                  _loc6_ = GameObject.FindGameObjectByName(_loc8_[_loc13_]);
                  if(_loc6_)
                  {
                     _loc6_.canOperate = true;
                  }
                  _loc13_++;
               }
               this._cd += param1;
               if(this._cd >= Number(this.gameObject.objectVo.properties.cd))
               {
                  _loc11_ = true;
               }
               else
               {
                  _loc11_ = false;
               }
            }
            if(_loc11_)
            {
               this._cd = 0;
               _loc5_ = 0;
               while(_loc5_ < this._mans.length)
               {
                  _loc3_ = this._mans[_loc5_].getComponent(ManEntity) as ManEntity;
                  _loc3_.isDie = false;
                  _loc3_.userVo.isDie = false;
                  _loc3_.userVo.SetHp(_loc3_.userVo.hpMax);
                  _loc3_.ToPlayIdle();
                  _loc5_++;
               }
            }
         }
      }
   }
}

