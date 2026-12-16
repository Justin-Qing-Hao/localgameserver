package prefabs.scripts.roles
{
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.SimpleTextLog;
   import models.proxys.SecretSkillConfigProxy;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   
   public class MoYuanEntity extends ManEntity
   {
      
      private var _isOpen:Boolean;
      
      private var cd:Number = 0;
      
      private var cdMax:Number = 10;
      
      private var cdMax2:Number = 0;
      
      private var readyCD:Number = 0;
      
      private var dmgAddPer:Number;
      
      public function MoYuanEntity(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.gameObject.visible = false;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(this.gameObject.parentGameObject)
         {
            if(this.gameObject.parentGameObject.isDie || this.gameObject.parentGameObject.deleted)
            {
               this.gameObject.FlagDelete();
            }
         }
         if(_isOpen && this.gameObject.parentGameObject)
         {
            cd -= param1;
            if(cd <= 0)
            {
               this._isOpen = false;
               this.gameObject.canNotSkill = true;
               this.readyCD = cdMax2;
               this.gameObject.visible = false;
               return;
            }
         }
         this.follow();
         if(readyCD > 0)
         {
            readyCD -= param1;
         }
      }
      
      private function follow() : void
      {
         this.gameObject.setPosition(this.gameObject.parentGameObject.Position.clone());
         this.gameObject.SetDirection(this.gameObject.parentGameObject.Direction.clone());
      }
      
      public function Open() : void
      {
         if(readyCD > 0)
         {
            SimpleTextLog.getIns().log2("准备cd还没有好");
            return;
         }
         this.gameObject.visible = true;
         this._isOpen = true;
         this.cd = cdMax;
         this.gameObject.canNotSkill = false;
      }
      
      override public function getFixedAdditional(param1:SkillParam) : Number
      {
         var _loc4_:CharEntity = null;
         var _loc8_:UserVO = null;
         var _loc3_:Array = null;
         var _loc7_:int = 0;
         var _loc2_:Number = NaN;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         if(this.gameObject.parentGameObject)
         {
            _loc4_ = this.gameObject.parentGameObject.getComponent(CharEntity) as CharEntity;
            if(_loc4_ && _loc4_.userVo)
            {
               _loc8_ = _loc4_.userVo as UserVO;
               _loc3_ = _loc8_.getSecretSkillBySkillId(1101600);
               if(_loc3_)
               {
                  _loc7_ = 0;
                  while(_loc7_ < _loc3_.length)
                  {
                     _loc2_ = Number(_loc3_[_loc7_].id);
                     _loc5_ = SecretSkillConfigProxy.getConfigById(_loc2_,false);
                     if(_loc5_ && _loc2_ == 11101001)
                     {
                        if(isNaN(dmgAddPer))
                        {
                           if(_loc5_.custom && _loc5_.custom != "")
                           {
                              _loc6_ = JSON.parse(_loc5_.custom).s;
                              if(_loc6_.dmgAddPer)
                              {
                                 dmgAddPer = _loc6_.dmgAddPer;
                              }
                           }
                        }
                        return this.dmgAddPer;
                     }
                     _loc7_++;
                  }
               }
            }
         }
         return 0;
      }
      
      override public function toAttack(param1:String, param2:SkillConfigVO) : void
      {
         if(param1 == "skill10")
         {
            if(param2.custom && param2.custom.survivalTime)
            {
               this.cdMax = param2.custom.survivalTime;
            }
            this.Open();
         }
         if(!this._isOpen)
         {
            return;
         }
         super.toAttack(param1,param2);
      }
      
      public function Close() : void
      {
         cd = 0;
      }
      
      override protected function checkSkillChangeParam(param1:SkillConfigVO) : void
      {
         var _loc11_:UserVO = null;
         var _loc6_:CharEntity = null;
         var _loc10_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc9_:int = 0;
         var _loc3_:Object = null;
         var _loc8_:Object = null;
         if(this.gameObject.parentGameObject)
         {
            _loc6_ = this.gameObject.parentGameObject.getComponent(CharEntity) as CharEntity;
            if(_loc6_ && _loc6_.userVo)
            {
               _loc11_ = _loc6_.userVo as UserVO;
            }
         }
         if(!_loc11_)
         {
            return;
         }
         var _loc5_:Array = [[1101010,1101810],[1101020,1101820],[1101030,1101830],[1101040,1101840],[1101060,1101860],[1101590,1101890]];
         _loc10_ = 0;
         while(_loc10_ < _loc5_.length)
         {
            _loc7_ = int(_loc5_[_loc10_][1]);
            _loc4_ = int(_loc5_[_loc10_][0]);
            if(_loc7_ == param1.id)
            {
               _loc2_ = _loc11_.getSecretSkillBySkillId(_loc4_);
               if(_loc2_)
               {
                  _loc9_ = 0;
                  while(_loc9_ < _loc5_.length)
                  {
                     _loc3_ = _loc2_[_loc9_];
                     if(_loc3_)
                     {
                        _loc8_ = SecretSkillConfigProxy.getConfigById(_loc3_.id,false);
                        if(_loc8_)
                        {
                           if(!_loc8_.skillAttrT && _loc8_.paramLink)
                           {
                              if(_loc8_.paramLink == "param1")
                              {
                                 param1.data = param1.datas[1];
                              }
                           }
                        }
                     }
                     _loc9_++;
                  }
               }
            }
            _loc10_++;
         }
      }
      
      override protected function getIsTakeSecret(param1:SkillConfigVO) : Object
      {
         var _loc6_:CharEntity = null;
         var _loc9_:UserVO = null;
         var _loc5_:Array = null;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(param1)
         {
            if(this.gameObject.parentGameObject)
            {
               _loc6_ = this.gameObject.parentGameObject.getComponent(CharEntity) as CharEntity;
               if(_loc6_ && _loc6_.userVo)
               {
                  _loc9_ = _loc6_.userVo as UserVO;
                  _loc5_ = [[1101010,1101810],[1101020,1101820],[1101030,1101830],[1101040,1101840],[1101060,1101860],[1101590,1101890]];
                  _loc4_ = 0;
                  _loc8_ = 0;
                  while(_loc8_ < _loc5_.length)
                  {
                     _loc7_ = int(_loc5_[_loc8_][1]);
                     _loc3_ = int(_loc5_[_loc8_][0]);
                     if(param1.id == _loc7_)
                     {
                        _loc4_ = _loc3_;
                        break;
                     }
                     _loc8_++;
                  }
                  _loc2_ = _loc9_.getSecretSkillBySkillId(_loc4_);
                  if(_loc2_)
                  {
                     return _loc2_;
                  }
               }
            }
         }
         return null;
      }
   }
}

