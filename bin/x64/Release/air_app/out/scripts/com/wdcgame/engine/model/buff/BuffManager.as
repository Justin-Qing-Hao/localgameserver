package com.wdcgame.engine.model.buff
{
   import com.wdcgame.engine.actions.man.IBuff;
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.proxy.BuffProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.wdcgame.utils.Vector2D;
   import flash.utils.Dictionary;
   import models.managers.CGModelManager;
   import prefabs.scripts.ManEntity;
   
   public class BuffManager extends Singleton implements IAnimatable
   {
      
      private var _insBuffs:Vector.<BuffVO> = new Vector.<BuffVO>();
      
      private var _buffConfigs:Dictionary = new Dictionary();
      
      public function BuffManager()
      {
         super();
      }
      
      public static function getIns() : BuffManager
      {
         return Singleton.getIns(BuffManager);
      }
      
      public function getAll() : Dictionary
      {
         var _loc2_:Object = ApplicationFacade.getInstance().retrieveProxy("BuffProxy").getData();
         for each(var _loc1_:Object in _loc2_)
         {
            getBuffConfigById(_loc1_.id);
         }
         return _buffConfigs;
      }
      
      public function getBuffConfigById(param1:int) : BuffConfigVO
      {
         if(CGModelManager.isUse)
         {
            return CGModelManager.getIns().getConfigVoById(param1,"Buff");
         }
         if(_buffConfigs[param1] == null)
         {
            _buffConfigs[param1] = BuffProxy.getConfigById(param1);
         }
         if(_buffConfigs[param1] == null)
         {
            throw new Error("找不到buff=" + param1);
         }
         return _buffConfigs[param1];
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:BuffVO = null;
         var _loc5_:int = 0;
         var _loc4_:BuffVO = null;
         var _loc2_:Boolean = false;
         if(_insBuffs.length > 0)
         {
         }
         _loc5_ = 0;
         while(_loc5_ < _insBuffs.length)
         {
            try
            {
               _loc3_ = _insBuffs[_loc5_];
               if(_loc3_)
               {
                  _loc3_.advanceTime(param1);
                  if(_loc3_.Deleted)
                  {
                     _loc3_.Destroy();
                     _loc4_ = _insBuffs[_loc5_];
                     _insBuffs[_loc5_] = null;
                  }
               }
            }
            catch(error:Error)
            {
               trace(error);
            }
            _loc5_++;
         }
         this.removeNull();
      }
      
      public function removeEntityBuffs(param1:IBuff, param2:BuffVO) : void
      {
         var _loc3_:BuffVO = null;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Vector.<BuffVO> = new Vector.<BuffVO>();
         _loc6_ = _loc6_.concat(getEntityBuffs(param1));
         var _loc4_:Vector.<BuffVO> = getBuffsBySender(param1);
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            if(_loc4_[_loc7_].config.destroyBySend)
            {
               _loc6_.push(_loc4_[_loc7_]);
            }
            _loc7_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc3_ = _loc6_[_loc5_];
            if(param2 != null)
            {
               if(_loc3_ != param2)
               {
                  delBuff(_loc3_);
               }
            }
            else
            {
               delBuff(_loc3_);
            }
            _loc5_++;
         }
      }
      
      public function removeEntityBuffByBuffId(param1:IBuff, param2:Array) : void
      {
         var _loc6_:int = 0;
         var _loc5_:BuffVO = null;
         var _loc4_:int = 0;
         var _loc3_:Vector.<BuffVO> = getEntityBuffs(param1);
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc5_ = _loc3_[_loc6_];
            _loc4_ = 0;
            while(_loc4_ < param2.length)
            {
               if(_loc5_.config.id == param2[_loc4_])
               {
                  delBuff(_loc5_);
                  break;
               }
               _loc4_++;
            }
            _loc6_++;
         }
      }
      
      public function removeEntityBuffsByType(param1:IBuff, param2:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:BuffVO = null;
         var _loc3_:Vector.<BuffVO> = getEntityBuffs(param1);
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = _loc3_[_loc5_];
            if(_loc4_.config.type == param2)
            {
               delBuff(_loc4_);
            }
            _loc5_++;
         }
      }
      
      public function removeEntityBuffsByType2(param1:IBuff, param2:int, param3:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:BuffVO = null;
         var _loc4_:Vector.<BuffVO> = getEntityBuffs(param1);
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc6_];
            if(_loc5_ && _loc5_.config.type == param2 && _loc5_.config.isDebuff == param3)
            {
               delBuff(_loc5_);
            }
            _loc6_++;
         }
      }
      
      public function delBuffStackById(param1:IBuff, param2:int, param3:int) : void
      {
         var _loc5_:BuffConfigVO = null;
         var _loc4_:Boolean = false;
         var _loc6_:BuffVO = this.getEntityBuffByBuffConfigId(param1,param2);
         if(_loc6_)
         {
            _loc5_ = _loc6_.config;
            if(_loc5_.replaceRule == 7)
            {
               if(_loc6_)
               {
                  _loc4_ = _loc6_.removeChildren(param2,param3);
                  _loc6_.receiveEntity.updateBuffVoNoEffect(_loc6_);
                  if(!_loc4_)
                  {
                     _loc6_.Destroy();
                  }
               }
            }
         }
      }
      
      public function delBuffStackById2(param1:IBuff, param2:int, param3:int) : void
      {
         var _loc5_:BuffConfigVO = null;
         var _loc4_:Boolean = false;
         var _loc6_:BuffVO = this.getEntityBuffByBuffConfigId(param1,param2);
         if(_loc6_)
         {
            _loc5_ = _loc6_.config;
            if(_loc6_)
            {
               _loc4_ = _loc6_.removeChildren(param2,param3);
               _loc6_.receiveEntity.updateBuffVoNoEffect(_loc6_);
               if(!_loc4_)
               {
                  _loc6_.Destroy();
               }
            }
         }
      }
      
      public function getBuffsBySender(param1:IBuff) : Vector.<BuffVO>
      {
         var _loc3_:BuffVO = null;
         var _loc4_:int = 0;
         var _loc2_:Vector.<BuffVO> = new Vector.<BuffVO>();
         _loc4_ = _insBuffs.length - 1;
         while(_loc4_ >= 0)
         {
            _loc3_ = _insBuffs[_loc4_];
            if(_loc3_ && _loc3_.sendEntity == param1)
            {
               _loc2_.push(_loc3_);
            }
            _loc4_--;
         }
         return _loc2_;
      }
      
      public function getEntityBuffs(param1:IBuff) : Vector.<BuffVO>
      {
         var _loc3_:BuffVO = null;
         var _loc4_:int = 0;
         var _loc2_:Vector.<BuffVO> = new Vector.<BuffVO>();
         _loc4_ = _insBuffs.length - 1;
         while(_loc4_ >= 0)
         {
            _loc3_ = _insBuffs[_loc4_];
            if(_loc3_ && _loc3_.receiveEntity == param1)
            {
               _loc2_.push(_loc3_);
            }
            _loc4_--;
         }
         return _loc2_;
      }
      
      public function getEntityBuffByBuffConfig(param1:IBuff, param2:BuffConfigVO) : BuffVO
      {
         var _loc4_:BuffVO = null;
         var _loc3_:BuffVO = null;
         var _loc6_:int = 0;
         var _loc5_:Vector.<BuffVO> = getEntityBuffs(param1);
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc6_];
            if(_loc4_ && _loc4_.config.group == param2.group && _loc4_.config.attributeT == param2.attributeT)
            {
               _loc3_ = _loc4_;
               break;
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public function getEntityBuffByBuffConfigId(param1:IBuff, param2:Number) : BuffVO
      {
         var _loc4_:BuffVO = null;
         var _loc3_:BuffVO = null;
         var _loc6_:int = 0;
         var _loc5_:Vector.<BuffVO> = getEntityBuffs(param1);
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc6_];
            if(_loc4_ && _loc4_.config.id == param2)
            {
               _loc3_ = _loc4_;
               break;
            }
            _loc6_++;
         }
         return _loc3_;
      }
      
      public function getEntityBuffByBuffConfigStack(param1:IBuff, param2:BuffConfigVO) : BuffVO
      {
         var _loc3_:BuffVO = null;
         var _loc5_:BuffVO = null;
         var _loc6_:int = 0;
         var _loc4_:Vector.<BuffVO> = getEntityBuffs(param1);
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc6_];
            if(!(_loc3_ && _loc3_.parent))
            {
               if(_loc3_ && _loc3_.config.group == param2.group && _loc3_.config.attributeT == param2.attributeT && _loc3_.config.stackMax > 0)
               {
                  _loc5_ = _loc3_;
                  break;
               }
            }
            _loc6_++;
         }
         return _loc5_;
      }
      
      private function removeNull() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _insBuffs.length)
         {
            if(_insBuffs[_loc1_] == null)
            {
               _insBuffs.splice(_loc1_,1);
               break;
            }
            _loc1_++;
         }
      }
      
      public function destroy() : void
      {
         _insBuffs.length = 0;
      }
      
      private function createBuff(param1:int, param2:IBuff, param3:IBuff, param4:Vector2D = null, param5:Object = null, param6:Object = null, param7:Object = null) : void
      {
         var _loc21_:int = 0;
         var _loc22_:Array = null;
         var _loc23_:int = 0;
         var _loc11_:ManEntity = null;
         _loc11_ = null;
         var _loc13_:int = 0;
         var _loc9_:BuffVO = null;
         _loc13_ = 0;
         _loc9_ = null;
         var _loc8_:Boolean = false;
         _loc9_ = null;
         var _loc19_:Boolean = false;
         _loc19_ = false;
         _loc13_ = 0;
         var _loc12_:Vector.<int> = undefined;
         var _loc15_:int = 0;
         _loc11_ = null;
         var _loc16_:BuffVO = null;
         var _loc10_:Number = NaN;
         var _loc14_:int = 0;
         _loc12_ = undefined;
         _loc15_ = 0;
         _loc11_ = null;
         _loc16_ = null;
         var _loc17_:BuffConfigVO = BuffProxy.getConfigById(param1);
         if(param3 && param3 is ManEntity && param3.isDie)
         {
            return;
         }
         if(param3 && param3 is ManEntity)
         {
            if(ManEntity(param3).manConfig.id == 2200013)
            {
               return;
            }
            if(ManEntity(param3).GetCanNotAddBuff())
            {
               return;
            }
            if(ManEntity(param3).manConfig && ManEntity(param3).manConfig.mianYiBuffType)
            {
               _loc21_ = 0;
               while(_loc21_ < ManEntity(param3).manConfig.mianYiBuffType.length)
               {
                  _loc22_ = ManEntity(param3).manConfig.mianYiBuffType[_loc21_].split("_");
                  if(_loc17_.type == int(_loc22_[0]))
                  {
                     if(_loc17_.isDebuff == int(_loc22_[1]))
                     {
                        return;
                     }
                  }
                  _loc21_++;
               }
            }
         }
         if(_loc17_.recCd > 0)
         {
            if(param3)
            {
               if(GameFrame.time - param3.getBuffAddedTimes(param1,_loc17_.recCd) < _loc17_.recCd)
               {
                  return;
               }
            }
         }
         if(_loc17_ && _loc17_.targets && param3)
         {
            if(_loc17_.targets.indexOf("0") == -1)
            {
               if(_loc17_.targets.indexOf(param3.gameObject.buffTagetType) < 0)
               {
                  SimpleTextLog.getIns().log2("targets不是相关的类型",_loc17_.id,_loc17_.name);
                  return;
               }
            }
         }
         if(param3 && param3 is ManEntity)
         {
            if(!(ManEntity(param3).userVo.isPvP || ManEntity(param3).userVo.isPvP2 || ManEntity(param3).userVo.isQc || ManEntity(param3).userVo.isPk))
            {
               if(ManEntity(param3).manConfig.actionStopActionByDS && ManEntity(param3).manConfig.actionStopActionByDS.indexOf(ManEntity(param3).GetCurrentActionState()) > -1)
               {
                  if(_loc17_.isDebuff == 1)
                  {
                     return;
                  }
                  if([2,3,4,444,11,17,64,65,85,109,101,201,202].indexOf(_loc17_.type) > -1)
                  {
                     return;
                  }
                  if([21,108,111,112].indexOf(_loc17_.type) > -1 && _loc17_.attributeV1 <= 0)
                  {
                     return;
                  }
               }
            }
         }
         var _loc20_:BuffVO = getEntityBuffByBuffConfig(param3,_loc17_);
         if(_loc17_.replaceRule == 0)
         {
            if(_loc20_)
            {
               return;
            }
         }
         else if(_loc17_.replaceRule == 1)
         {
            if(_loc20_)
            {
               delBuff(_loc20_);
            }
         }
         else if(_loc17_.replaceRule == 2)
         {
            if(_loc20_)
            {
               if(_loc20_.nowTime >= _loc17_.totalTime)
               {
                  return;
               }
               delBuff(_loc20_);
            }
         }
         else if(_loc17_.replaceRule != 3)
         {
            if(_loc17_.replaceRule == 4)
            {
               _loc20_ = getEntityBuffByBuffConfigStack(param3,_loc17_);
            }
            else if(_loc17_.replaceRule == 5)
            {
               _loc20_ = getEntityBuffByBuffConfigStack(param3,_loc17_);
            }
            else if(_loc17_.replaceRule == 7)
            {
               _loc20_ = getEntityBuffByBuffConfigStack(param3,_loc17_);
            }
            else if(_loc17_.replaceRule == 8 || _loc17_.replaceRule == 81)
            {
               _loc20_ = getEntityBuffByBuffConfigStack(param3,_loc17_);
            }
            else if(_loc17_.replaceRule == 6)
            {
               if(_loc20_)
               {
                  SimpleTextLog.getIns().log2("oldBuff.currentTime=" + _loc20_.currentTime);
                  _loc20_.nowTime -= _loc17_.totalTime;
                  _loc20_.currentTime -= _loc17_.totalTime;
                  return;
               }
            }
            else if(_loc17_.replaceRule == 61)
            {
               if(_loc20_)
               {
                  if(!_loc20_.data)
                  {
                     _loc20_.data = {"num":0};
                  }
                  if(_loc20_.data.num >= _loc17_.stackMax)
                  {
                     return;
                  }
                  SimpleTextLog.getIns().log2("oldBuff.currentTime=" + _loc20_.currentTime,_loc17_.id,_loc17_.name);
                  _loc20_.nowTime -= _loc17_.totalTime;
                  _loc20_.currentTime -= _loc17_.totalTime;
                  _loc20_.data.num += 1;
                  if(_loc17_.childrens && _loc17_.childrens.length > 0)
                  {
                     _loc23_ = 0;
                     while(_loc23_ < _loc17_.childrens.length)
                     {
                        createBuff(_loc17_.childrens[_loc23_],param2,param3,param4);
                        _loc23_++;
                     }
                  }
                  return;
               }
            }
         }
         if(param3 && param3 is ManEntity && _loc17_.isDebuff == 1)
         {
            _loc11_ = param3 as ManEntity;
            if(_loc11_.buffs_mian_yi2.length > 0)
            {
               return;
            }
         }
         if(param3 && param3 is ManEntity)
         {
            _loc11_ = param3 as ManEntity;
            if(_loc11_.buffs_mian_yi3.length > 0)
            {
               _loc13_ = 0;
               while(_loc13_ < _loc11_.buffs_mian_yi3.length)
               {
                  _loc9_ = _loc11_.buffs_mian_yi3[_loc13_];
                  if(_loc9_.attributeV1 == _loc17_.type && _loc9_.attributeV2 == _loc17_.isDebuff)
                  {
                     return;
                  }
                  _loc13_++;
               }
            }
            if(_loc11_.buffs_mian_yi5 && _loc11_.buffs_mian_yi5.length > 0)
            {
               _loc13_ = 0;
               while(_loc13_ < _loc11_.buffs_mian_yi5.length)
               {
                  _loc9_ = _loc11_.buffs_mian_yi5[_loc13_];
                  _loc8_ = _loc17_.type == 5 || _loc17_.type == 8 || _loc17_.type == 74 || _loc17_.type == 82 || _loc17_.type == 133;
                  if(_loc8_ && _loc17_.attributeT != "hp")
                  {
                     _loc8_ = false;
                  }
                  if(_loc17_.isDebuff == 1 && !_loc8_)
                  {
                     if(_loc9_.childrens && _loc9_.childrens.length > 0)
                     {
                        _loc9_.childrens[0].flagDelete();
                     }
                     else
                     {
                        _loc9_.flagDelete();
                     }
                     if(_loc9_.config.attributeV3 > 0)
                     {
                        BuffManager.getIns().createBuffs(_loc9_.config.attributeV3,_loc11_,_loc11_);
                     }
                     return;
                  }
                  _loc13_++;
               }
            }
            _loc9_ = _loc11_.buffs_mian_yi7;
            if(_loc9_)
            {
               _loc19_ = _loc9_.attributeVs.indexOf(_loc17_.type) > -1 && _loc17_.buffGrade < _loc9_.config.attributeV1;
               if(_loc19_)
               {
                  SimpleTextLog.getIns().log2("免疫127--",_loc17_.id,_loc17_.name);
                  return;
               }
            }
            _loc9_ = _loc11_.buffs_mian_yi8;
            if(_loc9_)
            {
               _loc19_ = _loc9_.attributeVs.indexOf(_loc17_.type) > -1 && _loc17_.buffGrade < _loc9_.config.attributeV1;
               if(_loc19_)
               {
                  SimpleTextLog.getIns().log2("免疫128--",_loc17_.id,_loc17_.name);
                  _loc9_.addOtherBuffOnRemoveStack();
                  _loc9_.removeStack();
                  return;
               }
            }
            if(_loc11_.buffs_mian_yi274 && _loc11_.buffs_mian_yi274.length > 0)
            {
               _loc13_ = 0;
               while(_loc13_ < _loc11_.buffs_mian_yi274.length)
               {
                  _loc9_ = _loc11_.buffs_mian_yi274[_loc13_];
                  if(_loc17_.isDebuff == 1 && _loc17_.buffGrade < _loc9_.config.attributeV1)
                  {
                     return;
                  }
                  _loc13_++;
               }
            }
         }
         if(_loc17_.recCd > 0)
         {
            if(param3)
            {
               param3.setBuffAddedTimes(param1,GameFrame.time);
            }
         }
         var _loc18_:BuffVO = new BuffVO();
         _loc18_.buildFromConfigVo(_loc17_);
         _loc18_.receiveEntity = param3;
         _loc18_.sendEntity = param2;
         _loc18_.attPos = param4;
         _loc18_.param = param6;
         _loc18_.otherData = param7;
         if(_loc17_.isIntervalDelay == false)
         {
            _loc18_.nowTime = _loc18_.interval;
         }
         if(param5)
         {
            if(param5.id)
            {
               _loc18_.sceneBuffId = param5.id;
            }
            if(param5.nowTime)
            {
               _loc18_.nowTime = param5.nowTime;
            }
            if(param5.totalTime)
            {
               _loc18_.totalTime = param5.totalTime;
               if(_loc18_.totalTime == -1)
               {
                  _loc18_.isForever = true;
               }
            }
            if(param5.resourceId)
            {
               _loc17_.resourceId = param5.resourceId;
            }
         }
         if(_loc17_.replaceRule == 4)
         {
            if(_loc20_)
            {
               _loc20_.addChildren(_loc18_);
               _loc18_.value = 0;
               _loc20_.Rest();
               if(_loc20_.value == undefined || isNaN(_loc20_.value))
               {
                  _loc20_.value = 0;
               }
               param3.updateStackBuff(_loc20_);
               _loc20_.RestTotalTime();
               _loc20_.interval = 0;
               if(_loc20_.config.isImmediate)
               {
                  _loc20_.advanceTime(GameFrame.PerTime);
               }
               return;
            }
         }
         else if(_loc17_.replaceRule == 5)
         {
            if(_loc20_)
            {
               _loc20_.addChildren(_loc18_);
               _loc18_.value = 0;
               _loc20_.RestTotalTime();
               return;
            }
         }
         else if(_loc17_.replaceRule == 7)
         {
            if(_loc20_)
            {
               _loc20_.addChildren(_loc18_);
               if(_loc17_.childrens != null)
               {
                  _loc12_ = _loc17_.childrens;
                  _loc15_ = 0;
                  for(; _loc15_ < _loc12_.length; _loc15_++)
                  {
                     param1 = _loc12_[_loc15_];
                     _loc17_ = BuffProxy.getConfigById(param1);
                     if(param3 && param3 is ManEntity && _loc17_.isDebuff == 1)
                     {
                        _loc11_ = param3 as ManEntity;
                        if(_loc11_.buffs_mian_yi2.length > 0)
                        {
                           continue;
                        }
                     }
                     if(_loc20_.canAddChildren())
                     {
                        if(!(_loc17_ && _loc17_.effectScene && GameFrame.battleModelManager.levelInfo && !GameFrame.battleModelManager.levelInfo.Config.isTown))
                        {
                           _loc16_ = new BuffVO();
                           _loc16_.buildFromConfigVo(_loc17_);
                           _loc16_.receiveEntity = param3;
                           _loc16_.sendEntity = param2;
                           _insBuffs.push(_loc16_);
                           param3.addBuffVo(_loc16_);
                           _loc18_.addChildren(_loc16_);
                           if(_loc16_.config.isImmediate)
                           {
                              _loc16_.advanceTime(GameFrame.PerTime);
                           }
                        }
                     }
                  }
               }
               param3.updateBuffVoNoEffect(_loc20_);
               return;
            }
         }
         else if(_loc17_.replaceRule == 8)
         {
            if(_loc20_)
            {
               _loc20_.addChildren(_loc18_,1);
               _loc18_.value = 0;
               _loc20_.Rest();
               if(_loc20_.value == undefined || isNaN(_loc20_.value))
               {
                  _loc20_.value = 0;
               }
               param3.updateStackBuff(_loc20_);
               _loc20_.RestTotalTime();
               _loc20_.interval = 0;
               return;
            }
         }
         else if(_loc17_.replaceRule == 81)
         {
            if(_loc20_)
            {
               _loc10_ = _loc20_.nowTime;
               if(_loc20_.childrens && _loc20_.childrens.length > 0)
               {
                  _loc14_ = 0;
                  while(_loc14_ < _loc20_.childrens.length)
                  {
                     _loc10_ = Math.max(_loc10_,_loc20_.childrens[_loc14_].nowTime);
                     _loc14_++;
                  }
               }
               _loc20_.addChildren(_loc18_,1);
               _loc18_.value = 0;
               _loc18_.nowTime = _loc20_.nowTime;
               _loc20_.Rest();
               if(_loc20_.value == undefined || isNaN(_loc20_.value))
               {
                  _loc20_.value = 0;
               }
               param3.updateStackBuff(_loc20_);
               _loc20_.RestTotalTime();
               _loc20_.interval = 0;
               return;
            }
         }
         else if(_loc17_.replaceRule == 9)
         {
            if(_loc20_)
            {
               _loc20_.addChildren(_loc18_);
               param3.updateStackBuff(_loc20_);
               return;
            }
         }
         SimpleTextLog.getIns().log2("createbuff--",_loc17_.id,param3.userVo ? param3.userVo.name : "null");
         _insBuffs.push(_loc18_);
         param3.addBuffVo(_loc18_);
         if(_loc18_.config.isImmediate)
         {
            _loc18_.advanceTime(GameFrame.PerTime);
         }
         if(_loc17_.childrens != null)
         {
            _loc12_ = _loc17_.childrens;
            _loc15_ = 0;
            for(; _loc15_ < _loc12_.length; _loc15_++)
            {
               param1 = _loc12_[_loc15_];
               _loc17_ = BuffProxy.getConfigById(param1);
               if(param3 && param3 is ManEntity && _loc17_.isDebuff == 1)
               {
                  _loc11_ = param3 as ManEntity;
                  if(_loc11_.buffs_mian_yi2.length > 0)
                  {
                     continue;
                  }
               }
               if(!(_loc17_ && _loc17_.effectScene && GameFrame.battleModelManager.levelInfo && !GameFrame.battleModelManager.levelInfo.Config.isTown))
               {
                  _loc16_ = new BuffVO();
                  _loc16_.buildFromConfigVo(_loc17_);
                  _loc16_.receiveEntity = param3;
                  _loc16_.sendEntity = param2;
                  _insBuffs.push(_loc16_);
                  param3.addBuffVo(_loc16_);
                  _loc18_.addChildren(_loc16_);
                  if(_loc16_.config.isImmediate)
                  {
                     _loc16_.advanceTime(GameFrame.PerTime);
                  }
               }
            }
         }
      }
      
      private function clearOld(param1:BuffConfigVO, param2:IBuff) : void
      {
         var _loc4_:BuffVO = null;
         var _loc6_:int = 0;
         var _loc3_:Boolean = false;
         var _loc5_:Vector.<BuffVO> = getEntityBuffs(param2);
         _loc6_ = _loc5_.length - 1;
         while(_loc6_ >= 0)
         {
            _loc4_ = _loc5_[_loc6_];
            if(_loc4_.config == param1)
            {
               delBuff(_loc4_);
               break;
            }
            _loc6_--;
         }
      }
      
      public function delBuff(param1:BuffVO) : void
      {
         var _loc2_:int = _insBuffs.indexOf(param1);
         if(_loc2_ > -1)
         {
            _insBuffs[_loc2_] = null;
         }
         param1.Destroy();
      }
      
      public function cloneBuffBy(param1:IBuff, param2:IBuff) : void
      {
         var _loc5_:int = 0;
         var _loc3_:BuffVO = null;
         var _loc4_:Vector.<BuffVO> = getEntityBuffs(param1);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc5_].clone();
            addbuffto(_loc3_,param2);
            _loc5_++;
         }
      }
      
      private function addbuffto(param1:BuffVO, param2:IBuff) : void
      {
         var _loc3_:BuffConfigVO = param1.config;
         if(_loc3_.replaceRule == 1)
         {
            clearOld(_loc3_,param2);
         }
         param1.receiveEntity = param2;
         _insBuffs.push(param1);
         param2.addBuffVo(param1);
         if(param1.config.isImmediate)
         {
            param1.advanceTime(GameFrame.PerTime);
         }
      }
      
      public function createBuffs(param1:int, param2:IBuff, param3:IBuff, param4:Vector2D = null, param5:Object = null, param6:Object = null, param7:Object = null) : void
      {
         var _loc8_:GameObject = null;
         var _loc14_:Vector.<GameObject> = undefined;
         var _loc11_:int = 0;
         var _loc9_:CharEntity = null;
         var _loc10_:Vector.<IBuff> = new Vector.<IBuff>();
         var _loc12_:int = 0;
         var _loc13_:BuffConfigVO = getBuffConfigById(param1);
         if(param3 == null)
         {
            if(_loc13_.toWho == 1)
            {
               _loc10_.push(param2);
            }
            else if(_loc13_.toWho == 11)
            {
               if(param2.userVo)
               {
                  _loc14_ = GameObject.FindGameObjectsByCampId(param2.userVo.campId);
                  _loc12_ = 0;
                  while(_loc12_ < _loc14_.length)
                  {
                     if(_loc14_[_loc12_].tags.indexOf("man") >= 0)
                     {
                        _loc10_.push(_loc14_[_loc12_].getComponent(IBuff));
                     }
                     _loc12_++;
                  }
               }
            }
            else if(_loc13_.toWho == 12)
            {
               if(param2.userVo)
               {
                  _loc14_ = GameObject.FindGameObjectsByCampId(param2.userVo.campId);
                  _loc12_ = 0;
                  while(_loc12_ < _loc14_.length)
                  {
                     if(_loc14_[_loc12_].tags.indexOf("man") >= 0)
                     {
                        if(_loc14_[_loc12_].getComponent(IBuff) != param2)
                        {
                           _loc10_.push(_loc14_[_loc12_].getComponent(IBuff));
                        }
                     }
                     _loc12_++;
                  }
               }
            }
            else if(_loc13_.toWho == 22)
            {
               if(param2.userVo)
               {
                  _loc14_ = GameObject.FindGameObjectsByNoCampIdMan(param2.userVo.campId);
                  _loc12_ = 0;
                  while(_loc12_ < _loc14_.length)
                  {
                     _loc10_.push(_loc14_[_loc12_].getComponent(IBuff));
                     _loc12_++;
                  }
               }
            }
            else if(_loc13_.toWho == 41)
            {
               _loc8_ = param2.gameObject.parentGameObject;
               if(_loc8_)
               {
                  _loc10_.push(_loc8_.getComponent(IBuff));
               }
            }
         }
         else
         {
            _loc10_.push(param3);
         }
         _loc11_ = 0;
         while(_loc11_ < _loc10_.length)
         {
            if(_loc13_.toWhoByMid > 0)
            {
               _loc9_ = _loc10_[_loc11_] as CharEntity;
               if(_loc9_)
               {
                  if(_loc9_.userVo.charId != _loc13_.toWhoByMid)
                  {
                     _loc10_[_loc11_] = null;
                  }
               }
            }
            if(_loc10_[_loc11_])
            {
               createBuff(param1,param2,_loc10_[_loc11_],param4,param5,param6,param7);
            }
            _loc11_++;
         }
      }
      
      public function getBuffByType(param1:IBuff, param2:int) : BuffVO
      {
         var _loc4_:int = 0;
         var _loc3_:Vector.<BuffVO> = getEntityBuffs(param1);
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_].type == param2)
            {
               return _loc3_[_loc4_];
            }
            _loc4_++;
         }
         return null;
      }
      
      public function removeEntityBuffBySend(param1:Object, param2:CharEntity) : void
      {
         var _loc3_:BuffVO = null;
         var _loc4_:int = 0;
         _loc4_ = _insBuffs.length - 1;
         while(_loc4_ >= 0)
         {
            _loc3_ = _insBuffs[_loc4_];
            if(_loc3_ && _loc3_.sendEntity == param1)
            {
               if(_loc3_.receiveEntity == param2)
               {
                  _loc3_.Destroy();
               }
               if(param2 == null)
               {
                  _loc3_.Destroy();
               }
            }
            _loc4_--;
         }
      }
      
      public function removeEntityBuffBySendAndId(param1:Object, param2:CharEntity, param3:Number) : void
      {
         var _loc4_:BuffVO = null;
         var _loc5_:int = 0;
         _loc5_ = _insBuffs.length - 1;
         while(_loc5_ >= 0)
         {
            _loc4_ = _insBuffs[_loc5_];
            if(_loc4_ && _loc4_.sendEntity == param1)
            {
               if(_loc4_ && _loc4_.receiveEntity == param2 && param3 == _loc4_.config.id)
               {
                  _loc4_.Destroy();
               }
               if(param2 == null)
               {
                  _loc4_.Destroy();
               }
            }
            _loc5_--;
         }
      }
      
      public function removeEntityBuffIsDebuff(param1:IBuff) : void
      {
         var _loc4_:BuffVO = null;
         var _loc6_:int = 0;
         var _loc5_:Vector.<BuffVO> = getEntityBuffs(param1);
         var _loc2_:CharEntity = param1 as CharEntity;
         var _loc3_:Array = [];
         if(_loc2_)
         {
            _loc3_ = _loc2_.getProtectBuffs();
            if(_loc3_.length > 0)
            {
            }
         }
         _loc6_ = 0;
         while(_loc6_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc6_];
            if(_loc4_ && _loc4_.config.isDebuff == 1 && _loc3_.indexOf(int(_loc4_.config.id / 100)) == -1)
            {
               delBuff(_loc4_);
            }
            _loc6_++;
         }
      }
      
      public function removeEntityBuffsByStill(param1:IBuff, param2:BuffVO) : void
      {
         var _loc3_:BuffVO = null;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Vector.<BuffVO> = new Vector.<BuffVO>();
         _loc6_ = _loc6_.concat(getEntityBuffs(param1));
         var _loc4_:Vector.<BuffVO> = getBuffsBySender(param1);
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            if(_loc4_[_loc7_].config.destroyBySend)
            {
               _loc6_.push(_loc4_[_loc7_]);
            }
            _loc7_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc3_ = _loc6_[_loc5_];
            if(_loc3_)
            {
               if(_loc3_.config.type == 6 || _loc3_.config.type == 21 || _loc3_.config.type == 11 || _loc3_.config.type == 17)
               {
                  if(param2 != null)
                  {
                     if(_loc3_ != param2)
                     {
                        delBuff(_loc3_);
                     }
                  }
                  else
                  {
                     delBuff(_loc3_);
                  }
               }
            }
            _loc5_++;
         }
      }
      
      public function getBuffByParam(param1:Object) : Vector.<BuffVO>
      {
         var _loc3_:BuffVO = null;
         var _loc4_:int = 0;
         var _loc2_:Vector.<BuffVO> = new Vector.<BuffVO>();
         _loc4_ = _insBuffs.length - 1;
         while(_loc4_ >= 0)
         {
            _loc3_ = _insBuffs[_loc4_];
            if(_loc3_ && _loc3_.param == param1)
            {
               _loc2_.push(_loc3_);
            }
            _loc4_--;
         }
         return _loc2_;
      }
      
      public function removeEntityBuffsByNoLv(param1:IBuff, param2:Array) : void
      {
         var _loc4_:BuffVO = null;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc8_:int = 0;
         var _loc7_:Vector.<BuffVO> = new Vector.<BuffVO>();
         _loc7_ = _loc7_.concat(getEntityBuffs(param1));
         var _loc5_:Vector.<BuffVO> = getBuffsBySender(param1);
         _loc9_ = 0;
         while(_loc9_ < _loc5_.length)
         {
            if(_loc5_[_loc9_].config.destroyBySend)
            {
               _loc7_.push(_loc5_[_loc9_]);
            }
            _loc9_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc4_ = _loc7_[_loc6_];
            _loc3_ = _loc4_.config.id.toString();
            _loc8_ = 0;
            while(_loc8_ < param2.length)
            {
               if(_loc3_.indexOf(String(param2[_loc8_])) > -1)
               {
                  delBuff(_loc4_);
                  break;
               }
               _loc8_++;
            }
            _loc6_++;
         }
      }
   }
}

