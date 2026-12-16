package com.ywxgame.models.manager
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Singleton;
   import controllers.ClickRoleHead;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import models.vo.module.MagicweaponEffectVo;
   import models.vo.players.ItemVo;
   import modules.utils.AttributeValue;
   import modules.utils.Unify;
   import prefabs.scripts.ManEntity;
   import xingdou.MazePropVO;
   
   public class MagicweaponManager extends Singleton
   {
      
      public function MagicweaponManager()
      {
         super();
      }
      
      public static function getIns() : MagicweaponManager
      {
         return Singleton.getIns(MagicweaponManager);
      }
      
      public function getInlayEmptyPos(param1:ItemVo) : int
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         var _loc5_:int = 0;
         var _loc2_:ItemVo = null;
         var _loc6_:* = -1;
         if(param1.inlayInfo.length == 0)
         {
            _loc6_ = 0;
         }
         else
         {
            _loc4_ = int(Unify.vo(param1.id).hole);
            _loc3_ = {};
            _loc5_ = 0;
            while(_loc5_ < param1.inlayInfo.length)
            {
               _loc2_ = param1.inlayInfo[_loc5_];
               _loc3_[_loc2_.pos] = _loc2_.pos;
               _loc5_++;
            }
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               if(!_loc3_.hasOwnProperty(_loc5_))
               {
                  _loc6_ = _loc5_;
                  break;
               }
               _loc5_++;
            }
         }
         return _loc6_;
      }
      
      public function getInlayRuneData(param1:ItemVo) : Object
      {
         var _loc7_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:Array = null;
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:Object = {};
         if(param1)
         {
            _loc7_ = 0;
            while(_loc7_ < param1.inlayInfo.length)
            {
               _loc3_ = param1.inlayInfo[_loc7_];
               _loc2_ = AttributeValue.getItemVoValues(_loc3_);
               _loc6_ = 0;
               while(_loc6_ < _loc2_.length)
               {
                  _loc5_ = _loc2_[_loc6_];
                  if(_loc4_[_loc5_.attributeName] == null)
                  {
                     _loc4_[_loc5_.attributeName] = {"num":_loc5_.num};
                  }
                  else
                  {
                     _loc4_[_loc5_.attributeName].num += _loc5_.num;
                  }
                  _loc6_++;
               }
               _loc7_++;
            }
         }
         return _loc4_;
      }
      
      public function getRuneFightPower(param1:ItemVo) : int
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:int = 0;
         if(param1)
         {
            _loc4_ = 0;
            while(_loc4_ < param1.inlayInfo.length)
            {
               _loc3_ = param1.inlayInfo[_loc4_];
               _loc2_ += FightPowerManager.getIns().getFightPowerByItemVo(_loc3_);
               _loc4_++;
            }
         }
         return _loc2_;
      }
      
      public function getPassivityEffect(param1:ItemVo) : MagicweaponEffectVo
      {
         var _loc7_:* = null;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Array = Unify.vo(param1.id).passivitySkill;
         var _loc6_:Array = Unify.vo(param1.id).passivitySkillOpen;
         var _loc3_:int = getRuneFightPower(param1);
         if(GameData.isDebug)
         {
            _loc3_ = 13000;
         }
         var _loc2_:int = -1;
         _loc8_ = 0;
         while(_loc8_ < _loc6_.length)
         {
            _loc5_ = int(_loc6_[_loc8_]);
            if(_loc3_ >= _loc5_)
            {
               _loc2_ = int(_loc4_[_loc8_]);
            }
            _loc8_++;
         }
         if(_loc2_ > 0)
         {
            return Unify.vo(_loc2_,"MagicweaponEffect") as MagicweaponEffectVo;
         }
         return null;
      }
      
      public function removeMagicSkill(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Vector.<BuffVO> = BuffManager.getIns().getBuffByParam(param1);
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] && isNaN(_loc2_[_loc3_].value))
            {
               _loc2_[_loc3_].value = 0;
            }
            BuffManager.getIns().delBuff(_loc2_[_loc3_]);
            _loc3_++;
         }
      }
      
      public function createMazeBattleItem(param1:MazePropVO, param2:UserVO) : void
      {
         var _loc8_:ManEntity = null;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc3_:Number = NaN;
         var _loc11_:Number = NaN;
         param1.UpdateProperty();
         var _loc5_:UserVO = param2;
         var _loc4_:GameObject = BattleModelManager.getIns().getEntityByUserVo(_loc5_);
         if(_loc4_)
         {
            _loc8_ = _loc4_.getComponent(ManEntity) as ManEntity;
            _loc6_ = {};
            ApplicationFacade.getInstance().sendNotification("nfAddMazeState",{
               "prop":param1,
               "userVo":_loc5_
            });
            for(var _loc10_:String in param1.property)
            {
               _loc7_ = param1.property[_loc10_];
               _loc3_ = Number(_loc7_.value);
               if(_loc7_.percent == true)
               {
                  if(_loc6_.hasOwnProperty(_loc10_) == false)
                  {
                     _loc6_[_loc10_] = 0;
                  }
                  var _loc12_:String = _loc10_;
                  var _loc13_:Number = _loc6_[_loc12_] + _loc3_;
                  _loc6_[_loc12_] = _loc13_;
                  _loc3_ = 0;
               }
               _loc5_.UpdatePropertyByFixed(_loc3_,_loc10_);
            }
            for(var _loc9_:String in _loc6_)
            {
               _loc3_ = Number(_loc6_[_loc9_]);
               _loc11_ = 1;
               try
               {
                  _loc11_ = Number(_loc5_["all" + _loc9_]);
               }
               catch(error:Error)
               {
               }
               _loc3_ *= _loc11_;
               _loc5_.UpdatePropertyByFixed(_loc3_,_loc9_);
            }
         }
      }
      
      public function createMazeBattleBuff(param1:MazePropVO, param2:UserVO, param3:String = "appear") : void
      {
         var m:ManEntity;
         var i:int;
         var buffid:Number;
         var buff:BuffConfigVO;
         var prop:MazePropVO = param1;
         var parentUserVo:UserVO = param2;
         var triggerType:String = param3;
         var u:UserVO = parentUserVo;
         var buffs:Vector.<BuffConfigVO> = this.getBattleBuffs(prop,u.charId,triggerType,-1);
         buffs = buffs.sort(function(param1:BuffConfigVO, param2:BuffConfigVO):int
         {
            if(param1.id > param2.id)
            {
               return 1;
            }
            if(param1.id < param2.id)
            {
               return -1;
            }
            return 0;
         });
         var g:GameObject = BattleModelManager.getIns().getEntityByUserVo(u);
         if(g)
         {
            m = g.getComponent(ManEntity) as ManEntity;
            i = 0;
            while(i < buffs.length)
            {
               buffid = buffs[i].id;
               buff = BuffManager.getIns().getBuffConfigById(buffid);
               if(buff.releaseBySkill <= 0)
               {
                  BuffManager.getIns().createBuffs(buffid,m,m,null,null,"magicWeaponSkill" + parentUserVo.userId + "_" + parentUserVo.ps);
               }
               i = i + 1;
            }
         }
      }
      
      public function getBattleBuffs(param1:MazePropVO, param2:int, param3:String, param4:Number) : Vector.<BuffConfigVO>
      {
         var _loc9_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc6_:Vector.<BuffConfigVO> = new Vector.<BuffConfigVO>();
         var _loc5_:Vector.<MazePropVO> = Vector.<MazePropVO>([param1]);
         _loc9_ = 0;
         while(_loc9_ < _loc5_.length)
         {
            if(param3 == "appear")
            {
               if(MagicweaponEffectVo(_loc5_[_loc9_].config).param == null)
               {
                  _loc6_ = _loc6_.concat(_loc5_[_loc9_].buffs);
               }
            }
            else if(MagicweaponEffectVo(_loc5_[_loc9_].config).param)
            {
               _loc7_ = MagicweaponEffectVo(_loc5_[_loc9_].config).param.triggers;
               _loc8_ = 0;
               while(_loc8_ < _loc7_.length)
               {
                  if(_loc7_[_loc8_].type == param3)
                  {
                     if(param4 == -1 || _loc7_[_loc8_].mids && _loc7_[_loc8_].mids.indexOf(param4) > -1)
                     {
                        if(_loc5_[_loc9_].buffs)
                        {
                           _loc6_ = _loc6_.concat(_loc5_[_loc9_].buffs);
                        }
                     }
                  }
                  _loc8_++;
               }
            }
            _loc9_++;
         }
         return _loc6_;
      }
      
      public function updateRuneToBody(param1:ItemVo, param2:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         if(ClickRoleHead.userVo.equipments.amulet)
         {
            if(ClickRoleHead.userVo.equipments.amulet.entityId == param1.entityId)
            {
               ClickRoleHead.userVo.equipments.removeItem(param1);
               _loc4_ = 0;
               while(_loc4_ < param1.inlayInfo.length)
               {
                  _loc3_ = param1.inlayInfo[_loc4_];
                  if(_loc3_.entityId == param2.entityId)
                  {
                     _loc3_.buildFromObject(param2);
                  }
                  _loc4_++;
               }
               ClickRoleHead.userVo.equipments.addItem(param1);
            }
         }
      }
   }
}

