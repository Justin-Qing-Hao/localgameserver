package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import flash.display.MovieClip;
   import models.vo.UserVO;
   
   public class CollectPowerEntity extends TriggerEntity
   {
      
      private var _buffs:Array;
      
      private var whoTriggerTag:Array;
      
      private var whoTriggerCharIds:Array;
      
      private var _nowTime:int = 0;
      
      private var _delayTime:Number;
      
      private var _enters1:Array = [];
      
      private var ass1:Class;
      
      private var ass2:Class;
      
      private var addPowBySecond:Number;
      
      private var _maxPower:int;
      
      private var isZeroHideBuffBar:Boolean;
      
      private var addPowStates:Array;
      
      private var subPowStates:Array;
      
      private var subPowBySecond:Number;
      
      public function CollectPowerEntity()
      {
         super(null);
      }
      
      override public function Awake() : void
      {
         var _loc3_:int = 0;
         this._objectVo = this.gameObject.objectVo;
         super.Awake();
         _buffs = [];
         this._maxPower = 0;
         if(this.objectVo.properties.hasOwnProperty("maxPower"))
         {
            this._maxPower = this.objectVo.properties.maxPower;
         }
         addPowBySecond = 0;
         addPowBySecond = this.objectVo.properties.addPowBySecond;
         this.subPowBySecond = this.objectVo.properties.subPowBySecond;
         this.addPowStates = String(this.objectVo.properties.addPowStates).split(";");
         this.subPowStates = String(this.objectVo.properties.subPowStates).split(";");
         this.subPowBySecond = this.objectVo.properties.subPowBySecond;
         _buffs = [];
         if(this.objectVo.properties.hasOwnProperty("buffIds"))
         {
            _buffs = String(this.objectVo.properties.buffIds).split(";");
         }
         whoTriggerTag = String(this.objectVo.properties.whoTriggerTag).split(";");
         whoTriggerCharIds = null;
         if(this.objectVo.properties.hasOwnProperty("whoTriggerCharIds"))
         {
            whoTriggerCharIds = String(this.objectVo.properties.whoTriggerCharIds).split(";");
            _loc3_ = 0;
            while(_loc3_ < whoTriggerCharIds.length)
            {
               whoTriggerCharIds[_loc3_] = Number(whoTriggerCharIds[_loc3_]);
               _loc3_++;
            }
         }
         this._delayTime = 0;
         if(this.objectVo.properties.hasOwnProperty("delayTime"))
         {
            this._delayTime = this.objectVo.properties.delayTime;
         }
         this.isZeroHideBuffBar = false;
         if(this.objectVo.properties.hasOwnProperty("isZeroHideBuffBar"))
         {
            this.isZeroHideBuffBar = this.objectVo.properties.isZeroHideBuffBar;
         }
         var _loc1_:String = GameFrame.battleModelManager.levelInfo.Config.mapURL;
         _loc1_ = AssetsURL.getMapURL(_loc1_) + ".swf";
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(_loc1_);
         ass1 = _loc2_.getClass(this.objectVo.properties.ass1) as Class;
         ass2 = _loc2_.getClass(this.objectVo.properties.ass2) as Class;
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc2_:int = 0;
         if(param1.body == this.body)
         {
            if(param1.otherBody && param1.otherBody.noTrigger)
            {
               return;
            }
            _loc2_ = 0;
            while(_loc2_ < param1.otherGameObject.tags.length)
            {
               if(whoTriggerTag.indexOf(param1.otherGameObject.tags[_loc2_]) > -1)
               {
                  if(objectVo.properties.hasOwnProperty("campId"))
                  {
                     if(param1.otherGameObject.campId == objectVo.properties["campId"])
                     {
                        whoEnter(param1.otherGameObject);
                     }
                  }
                  else
                  {
                     whoEnter(param1.otherGameObject);
                  }
                  break;
               }
               _loc2_++;
            }
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc6_:Object = null;
         var _loc5_:MovieClip = null;
         var _loc3_:Number = NaN;
         var _loc4_:CharEntity = null;
         var _loc2_:BuffVO = null;
         super.doInAdvance(param1);
         _loc7_ = 0;
         while(_loc7_ < _enters1.length)
         {
            _loc6_ = _enters1[_loc7_];
            _loc6_.power = _loc6_.power + param1 * this.subPowBySecond;
            if(_loc6_.power >= _loc6_.maxPower)
            {
               _loc6_.power = _loc6_.maxPower;
            }
            else if(_loc6_.power <= 0)
            {
               _loc6_.power = 0;
            }
            _loc5_ = _loc6_.icon;
            _loc3_ = _loc6_.power / _loc6_.maxPower;
            if(_loc5_)
            {
               _loc5_.mc_mask.scaleX = _loc3_;
            }
            if(!_loc6_.buffVo)
            {
               if(_loc3_ >= 1)
               {
                  createBuff(_loc6_.gameObject,_loc6_);
               }
            }
            else
            {
               _loc4_ = _loc6_.gameObject.getComponent(CharEntity) as CharEntity;
               if(_loc4_)
               {
                  _loc2_ = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc4_,_loc6_.buffId);
                  if(!_loc2_)
                  {
                     if(_loc6_.icon)
                     {
                        _loc4_.ClearTimeBuff(_loc6_.icon);
                        _loc6_.icon = null;
                     }
                     _loc5_ = new ass1();
                     _loc5_.mc_mask.scaleX = 0;
                     _loc6_.icon = _loc5_;
                     _loc5_.mouseEnabled = _loc5_.mouseChildren = false;
                     _loc4_.ShowTimeBuff(_loc5_);
                     _loc6_.buffVo = null;
                     _loc6_.power = 0;
                  }
                  else
                  {
                     _loc3_ = (_loc2_.totalTime - _loc2_.currentTime) / _loc2_.totalTime;
                     _loc5_.mc_mask.scaleX = _loc3_;
                  }
               }
            }
            _loc7_++;
         }
      }
      
      private function createBuff(param1:GameObject, param2:Object) : void
      {
         var _loc3_:CharEntity = null;
         var _loc5_:int = 0;
         var _loc4_:MovieClip = null;
         _loc5_ = 0;
         while(_loc5_ < _buffs.length)
         {
            _loc3_ = param1.getComponent(CharEntity) as CharEntity;
            BuffManager.getIns().createBuffs(_buffs[_loc5_],this.gameObject,_loc3_);
            param2.buffId = _buffs[_loc5_];
            param2.buffVo = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc3_,param2.buffId);
            if(_loc3_)
            {
               if(param2.icon)
               {
                  _loc3_.ClearTimeBuff(param2.icon);
                  param2.icon = null;
               }
               _loc4_ = new ass2();
               _loc4_.mc_mask.scaleX = 0;
               param2.icon = _loc4_;
               _loc4_.mouseEnabled = _loc4_.mouseChildren = false;
               _loc3_.ShowTimeBuff(_loc4_);
               UserVO(_loc3_.userVo).hurtPowerNum = 0;
            }
            _loc5_++;
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc2_:int = 0;
         if(param1.body == this.body)
         {
            if(param1.otherBody && param1.otherBody.noTrigger)
            {
               return;
            }
            _loc2_ = 0;
            while(_loc2_ < param1.otherGameObject.tags.length)
            {
               if(whoTriggerTag.indexOf(param1.otherGameObject.tags[_loc2_]) > -1)
               {
                  whoExit(param1.otherGameObject);
                  break;
               }
               _loc2_++;
            }
         }
      }
      
      override protected function whoEnter(param1:GameObject) : void
      {
         var _loc3_:CharEntity = null;
         var _loc4_:MovieClip = null;
         super.whoEnter(param1);
         _loc3_ = param1.getComponent(CharEntity) as CharEntity;
         var _loc5_:Boolean = true;
         if(this.objectVo.properties.hasOwnProperty("includeSummon"))
         {
            _loc5_ = Boolean(this.objectVo.properties.includeSummon);
         }
         if(_loc3_ && _loc3_.summonSkill && _loc5_ == false)
         {
            return;
         }
         var _loc2_:Boolean = true;
         if(this.whoTriggerCharIds)
         {
            _loc2_ = false;
            if(_loc3_ && _loc3_.userVo && this.whoTriggerCharIds.indexOf(_loc3_.userVo.charId) > -1)
            {
               _loc2_ = true;
            }
         }
         if(!_loc2_)
         {
            return;
         }
         if(_loc3_)
         {
            _loc4_ = new ass1();
            _loc4_.mc_mask.scaleX = 0;
            _loc3_.ShowTimeBuff(_loc4_);
            _enters1.push({
               "gameObject":param1,
               "power":0,
               "maxPower":this._maxPower,
               "icon":_loc4_,
               "buffId":this._buffs[0]
            });
         }
      }
      
      override protected function whoExit(param1:GameObject) : void
      {
         var _loc4_:int = 0;
         var _loc3_:GameObject = null;
         var _loc2_:CharEntity = null;
         super.whoExit(param1);
         _loc4_ = 0;
         while(_loc4_ < _enters1.length)
         {
            if(_enters1[_loc4_].gameObject == param1)
            {
               _loc3_ = _enters1[_loc4_].gameObject;
               _loc2_ = _loc3_.getComponent(CharEntity) as CharEntity as CharEntity;
               if(_loc2_)
               {
                  _loc2_.ClearTimeBuff(_enters1[_loc4_].icon);
                  BuffManager.getIns().removeEntityBuffByBuffId(_loc2_,[_enters1[_loc4_].buffId]);
               }
               _enters1.splice(_loc4_,1);
               break;
            }
            _loc4_++;
         }
      }
      
      public function addPower(param1:GameObject, param2:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _enters1.length)
         {
            if(_enters1[_loc3_].gameObject == param1)
            {
               if(!_enters1[_loc3_].buffVo)
               {
                  _enters1[_loc3_].power += param2;
               }
               break;
            }
            _loc3_++;
         }
      }
   }
}

