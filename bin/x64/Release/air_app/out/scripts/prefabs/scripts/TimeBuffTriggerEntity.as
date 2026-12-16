package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.prefabs.scripts.TriggerEntity;
   import com.wdcgame.tile.model.ObjectVO;
   import flash.display.MovieClip;
   import models.vo.EnvTimeBuff;
   import models.vo.UserVO;
   
   public class TimeBuffTriggerEntity extends TriggerEntity
   {
      
      private var _rangeBuffs:Array;
      
      private var _rangeSkillIds:Array;
      
      private var _buffs:Array;
      
      private var whoTriggerTag:Array;
      
      private var whoTriggerCharIds:Array;
      
      private var _nowTime:int = 0;
      
      private var _delayTime:Number;
      
      private var _envs:Array = [];
      
      private var ass1:Class;
      
      private var ass2:Class;
      
      private var _isUseTime:Boolean;
      
      private var _isUsePower:Boolean;
      
      private var _maxPower:int;
      
      private var isUseCamp2Power:Boolean;
      
      private var isZeroHideBuffBar:Boolean;
      
      private var subTimeByBuff:Boolean;
      
      private var interTimeAdd:Number;
      
      private var interTimeAddBuffs:Array;
      
      private var _tempInterAddTime:Number;
      
      private var exitDelBuff:Boolean;
      
      public function TimeBuffTriggerEntity(param1:ObjectVO)
      {
         super(param1);
      }
      
      override public function Awake() : void
      {
         var _loc5_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         super.Awake();
         _rangeBuffs = [];
         this._isUseTime = true;
         this._isUsePower = false;
         if(this.objectVo.properties.hasOwnProperty("isUseTime"))
         {
            this._isUseTime = this.objectVo.properties.isUseTime;
         }
         if(this.objectVo.properties.hasOwnProperty("isUsePower"))
         {
            this._isUsePower = this.objectVo.properties.isUsePower;
         }
         this._maxPower = 0;
         if(this.objectVo.properties.hasOwnProperty("maxPower"))
         {
            this._maxPower = this.objectVo.properties.maxPower;
         }
         isUseCamp2Power = false;
         if(this.objectVo.properties.hasOwnProperty("isUseCamp2Power"))
         {
            this.isUseCamp2Power = this.objectVo.properties.isUseCamp2Power;
         }
         if(this.objectVo.properties.hasOwnProperty("rangeBuffIds"))
         {
            _rangeBuffs = String(this.objectVo.properties.rangeBuffIds).split(";");
         }
         _rangeSkillIds = [];
         if(this.objectVo.properties.hasOwnProperty("rangeSkillIds"))
         {
            _rangeSkillIds = String(this.objectVo.properties.rangeSkillIds).split(";");
            _loc5_ = 0;
            while(_loc5_ < _rangeSkillIds.length)
            {
               _loc4_ = _rangeSkillIds[_loc5_].split("_");
               _rangeSkillIds[_loc5_] = {
                  "mid":Number(_loc4_[0]),
                  "skid":Number(_loc4_[1])
               };
               _loc5_++;
            }
         }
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
         this.subTimeByBuff = true;
         if(this.objectVo.properties.hasOwnProperty("subTimeByBuff"))
         {
            this.subTimeByBuff = this.objectVo.properties.subTimeByBuff;
         }
         this.interTimeAdd = 0;
         if(this.objectVo.properties.hasOwnProperty("interTimeAdd"))
         {
            this.interTimeAdd = this.objectVo.properties.interTimeAdd;
            this._tempInterAddTime = this.interTimeAdd;
         }
         this.interTimeAddBuffs = [];
         if(this.objectVo.properties.hasOwnProperty("interTimeAddBuffs"))
         {
            this.interTimeAddBuffs = String(this.objectVo.properties.interTimeAddBuffs).split(";");
         }
         this.exitDelBuff = false;
         if(this.objectVo.properties.hasOwnProperty("exitDelBuff"))
         {
            this.exitDelBuff = this.objectVo.properties.exitDelBuff;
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
         if(param1.otherBody && param1.otherBody.noTrigger)
         {
            return;
         }
         if(param1.body == this.body)
         {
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
         var _loc8_:int = 0;
         var _loc6_:EnvTimeBuff = null;
         var _loc4_:CharEntity = null;
         var _loc5_:MovieClip = null;
         var _loc3_:Number = NaN;
         var _loc2_:BuffVO = null;
         var _loc7_:int = 0;
         super.doInAdvance(param1);
         _loc8_ = 0;
         while(_loc8_ < _envs.length)
         {
            _loc6_ = _envs[_loc8_];
            _loc6_.advanceTime(param1);
            _loc5_ = _loc6_.icon;
            _loc3_ = _loc6_.getTimePer();
            _loc4_ = _loc6_.gameObject.getComponent(CharEntity) as CharEntity;
            if(_loc4_)
            {
               if(_loc5_)
               {
                  _loc5_.mc_mask.scaleX = _loc3_;
                  if(_loc5_.mc_eff1)
                  {
                     _loc5_.mc_eff1.x = _loc5_.mc_mask.x + _loc5_.mc_mask.width;
                  }
                  if(isZeroHideBuffBar && _loc3_ <= 0)
                  {
                     _loc5_.visible = false;
                  }
                  else
                  {
                     _loc5_.visible = true;
                  }
               }
               if(!_loc6_.buffVo)
               {
                  if(_loc3_ >= 1)
                  {
                     createBuff(_loc6_,_loc6_.gameObject);
                  }
               }
               else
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
                     _loc6_.growTime = 0;
                     _loc6_.buffVo = null;
                  }
                  if(_loc2_ && this.interTimeAdd > 0)
                  {
                     this._tempInterAddTime -= param1;
                     if(this._tempInterAddTime <= 0)
                     {
                        _loc7_ = 0;
                        while(_loc7_ < this.interTimeAddBuffs.length)
                        {
                           BuffManager.getIns().createBuffs(this.interTimeAddBuffs[_loc7_],this.gameObject,_loc4_);
                           _loc7_++;
                        }
                        this._tempInterAddTime = this.interTimeAdd;
                     }
                  }
               }
            }
            _loc8_++;
         }
      }
      
      private function createBuff(param1:EnvTimeBuff, param2:GameObject) : void
      {
         var _loc3_:CharEntity = null;
         var _loc9_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc8_:GameObject = null;
         var _loc7_:int = 0;
         var _loc6_:Object = null;
         var _loc5_:SkillConfigVO = null;
         _loc9_ = 0;
         while(_loc9_ < _rangeBuffs.length)
         {
            _loc3_ = param2.getComponent(CharEntity) as CharEntity;
            BuffManager.getIns().createBuffs(_rangeBuffs[_loc9_],this.gameObject,_loc3_);
            param1.buffId = _rangeBuffs[_loc9_];
            param1.buffVo = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc3_,param1.buffId);
            if(_loc3_)
            {
               if(param1.icon)
               {
                  _loc3_.ClearTimeBuff(param1.icon);
                  param1.icon = null;
               }
               _loc4_ = new ass2();
               _loc4_.mc_mask.scaleX = 0;
               param1.icon = _loc4_;
               _loc4_.mouseEnabled = _loc4_.mouseChildren = false;
               _loc3_.ShowTimeBuff(_loc4_);
               UserVO(_loc3_.userVo).hurtPowerNum = 0;
            }
            _loc9_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _rangeSkillIds.length)
         {
            _loc6_ = _rangeSkillIds[_loc7_];
            _loc8_ = GameFrame.battleModelManager.getEntityByCharId(_loc6_.mid);
            if(_loc8_)
            {
               _loc3_ = _loc8_.getComponent(CharEntity) as CharEntity;
               _loc5_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc6_.skid);
               _loc3_.RelaseSkill(_loc5_,_loc8_.Position.clone(),_loc8_.Direction.clone());
            }
            _loc7_++;
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc2_:int = 0;
         if(param1.otherBody && param1.otherBody.noTrigger)
         {
            return;
         }
         if(param1.body == this.body)
         {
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
         var _loc6_:Boolean = true;
         if(this.objectVo.properties.hasOwnProperty("includeSummon"))
         {
            _loc6_ = Boolean(this.objectVo.properties.includeSummon);
         }
         if(_loc3_ && _loc3_.summonSkill && _loc6_ == false)
         {
            return;
         }
         if(_loc3_ && _loc3_.userVo && _loc3_.userVo.noAddEnvBuff)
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
         var _loc5_:EnvTimeBuff = new EnvTimeBuff(param1,this._delayTime,this._isUseTime,this._maxPower,this.isUseCamp2Power,this.subTimeByBuff);
         _envs.push(_loc5_);
         if(_loc3_)
         {
            _loc3_.addEnvTimeBuff(_loc5_);
            _loc4_ = new ass1();
            _loc4_.mc_mask.scaleX = 0;
            _loc5_.icon = _loc4_;
            _loc3_.ShowTimeBuff(_loc4_);
         }
      }
      
      override protected function whoExit(param1:GameObject) : void
      {
         var _loc3_:EnvTimeBuff = null;
         var _loc2_:CharEntity = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         super.whoExit(param1);
         var _loc4_:EnvTimeBuff = null;
         _loc6_ = 0;
         while(_loc6_ < _envs.length)
         {
            _loc3_ = _envs[_loc6_];
            if(_loc3_.gameObject == param1)
            {
               _loc2_ = param1.getComponent(CharEntity) as CharEntity;
               _loc4_ = _loc3_;
               _envs.splice(_loc6_,1);
               break;
            }
            _loc6_++;
         }
         if(_loc2_ && _loc4_ && this.exitDelBuff)
         {
            if(_loc4_.icon)
            {
               _loc2_.ClearTimeBuff(_loc4_.icon);
               _loc4_.icon = null;
            }
            _loc5_ = 0;
            while(_loc5_ < this.interTimeAddBuffs.length)
            {
               BuffManager.getIns().removeEntityBuffByBuffId(_loc2_,[this.interTimeAddBuffs[_loc5_]]);
               _loc5_++;
            }
         }
      }
   }
}

