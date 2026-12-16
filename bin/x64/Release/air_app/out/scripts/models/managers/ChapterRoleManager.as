package models.managers
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.vo.TaskDataVo;
   import models.vo.UserVO;
   import models.vo.module.ChapterRoleAttVo;
   import models.vo.module.ChapterRoleHelperVo;
   import models.vo.module.ChapterRoleMagicweaponVo;
   import models.vo.module.ChapterRoleTalentVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.Equipment;
   import modules.utils.Unify;
   
   public class ChapterRoleManager extends Singleton
   {
      
      private var helpVo:ChapterRoleHelperVo;
      
      private var userVo:UserVO;
      
      private var data:Object;
      
      private var vosData:Object;
      
      public function ChapterRoleManager()
      {
         super();
      }
      
      public static function getIns() : ChapterRoleManager
      {
         return Singleton.getIns(ChapterRoleManager);
      }
      
      public function initData(param1:Object) : void
      {
         if(param1.hasOwnProperty("chapter"))
         {
            data = param1.chapter;
            this.updateLevelHistory(data.dungeon);
         }
         this.userVo = null;
      }
      
      private function updateLevelHistory(param1:Object) : void
      {
         for(var _loc2_:int in param1)
         {
            LevelModelManager.getIns().updateRecord(_loc2_,param1[_loc2_]);
         }
      }
      
      public function get energy() : int
      {
         if(data && data.energy)
         {
            return data.energy;
         }
         return 0;
      }
      
      public function get roleData() : Object
      {
         var _loc2_:Object = null;
         var _loc3_:ChapterRoleAttVo = null;
         var _loc4_:Object = null;
         var _loc1_:Object = null;
         if(data && data.role)
         {
            _loc2_ = data.role;
            _loc3_ = Unify.vo(_loc2_.id + "_" + _loc2_.level,"ChapterRoleAtt");
            _loc4_ = _loc3_.cloneToObject();
            _loc2_.config = Unify.vo(_loc2_.id,"ChapterRole");
            _loc2_.attr = {};
            for(var _loc5_:String in _loc4_)
            {
               if(!_loc2_.attr[_loc5_])
               {
                  _loc2_.attr[_loc5_] = 0;
               }
               var _loc6_:* = _loc5_;
               var _loc7_:* = _loc2_.attr[_loc6_] + _loc4_[_loc5_];
               _loc2_.attr[_loc6_] = _loc7_;
            }
            _loc1_ = talentAttr;
            if(_loc1_)
            {
               for(_loc5_ in _loc1_)
               {
                  if(!_loc2_.attr[_loc5_])
                  {
                     _loc2_.attr[_loc5_] = 0;
                  }
                  _loc7_ = _loc5_;
                  _loc6_ = _loc2_.attr[_loc7_] + _loc1_[_loc5_];
                  _loc2_.attr[_loc7_] = _loc6_;
               }
               _loc2_.passiveSkills = _loc1_.passiveSkills;
               _loc2_.skills = _loc1_.skills;
            }
            return _loc2_;
         }
         return null;
      }
      
      public function get skill() : Object
      {
         return data.role.skill;
      }
      
      public function get amulet() : Object
      {
         var _loc1_:Object = data.role.amulet;
         if(_loc1_ && _loc1_.hasOwnProperty("id"))
         {
            return _loc1_;
         }
         return null;
      }
      
      public function get talentAttr() : Object
      {
         var _loc5_:Object = null;
         var _loc1_:int = 0;
         var _loc12_:ChapterRoleMagicweaponVo = null;
         var _loc2_:Number = NaN;
         var _loc7_:Object = null;
         var _loc6_:int = 0;
         var _loc10_:ChapterRoleTalentVo = null;
         var _loc11_:Number = NaN;
         var _loc3_:Array = null;
         var _loc8_:int = 0;
         var _loc4_:Number = NaN;
         if(amulet)
         {
            _loc5_ = amulet.talent;
            _loc1_ = int(amulet.level);
            _loc12_ = Unify.vo(amulet.id,"ChapterRoleMagicweapon");
            _loc2_ = Number(_loc12_.attributeV1.split(";")[_loc1_]);
            _loc7_ = {};
            _loc7_.passiveSkills = [];
            for(var _loc9_:String in _loc5_)
            {
               _loc6_ = int(_loc5_[_loc9_]);
               _loc10_ = Unify.vo(_loc9_,"ChapterRoleTalent");
               if(_loc10_.skillId == "-1")
               {
                  _loc11_ = Number(_loc10_.attributeV1.split(";")[_loc6_]);
                  if(!_loc7_[_loc10_.attributeT1])
                  {
                     _loc7_[_loc10_.attributeT1] = 0;
                  }
                  var _loc14_:String = _loc10_.attributeT1;
                  var _loc15_:Number = _loc7_[_loc14_] + _loc11_;
                  _loc7_[_loc14_] = _loc15_;
               }
               else
               {
                  _loc3_ = _loc10_.skillId.split(";");
                  _loc8_ = _loc6_;
                  if(_loc8_ >= _loc3_.length)
                  {
                     _loc8_ = _loc3_.length - 1;
                  }
                  _loc7_.passiveSkills.push(Number(_loc3_[_loc8_]));
               }
            }
            _loc7_.skills = [];
            _loc3_ = _loc12_.skillId.split(";");
            _loc8_ = _loc1_;
            if(_loc8_ >= _loc3_.length)
            {
               _loc8_ = _loc3_.length - 1;
            }
            _loc7_.skills.push(_loc3_[_loc8_]);
            for(var _loc13_:String in _loc7_)
            {
               if(_loc13_ == _loc12_.attributeT1)
               {
                  _loc4_ = Unify.round(_loc7_[_loc13_] * _loc2_);
                  _loc7_[_loc13_] += _loc4_;
               }
            }
            return _loc7_;
         }
         return null;
      }
      
      public function get helperVo() : ChapterRoleHelperVo
      {
         if(!helpVo)
         {
            helpVo = Unify.vo(1,"ChapterRoleHelper");
         }
         return helpVo;
      }
      
      public function getHasReward(param1:int) : Boolean
      {
         return data.starReward.hasOwnProperty(param1);
      }
      
      public function getStarNum() : int
      {
         var _loc5_:int = 0;
         var _loc3_:LevelRecordVO = null;
         var _loc1_:int = 0;
         var _loc2_:Array = ChapterRoleManager.getIns().helperVo.dungeon.split(";");
         var _loc4_:int = int(_loc2_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc3_ = ItemVoManager.getIns().getLevelRecordById(_loc2_[_loc5_]);
            _loc1_ += _loc3_.star;
            _loc3_ && _loc1_;
            _loc5_++;
         }
         return _loc1_;
      }
      
      public function get dungeonCount() : int
      {
         return Unify.objLength(data.dungeon);
      }
      
      public function getDungeonById(param1:int) : Object
      {
         return data.dungeon[param1];
      }
      
      public function getHasMoreWelfare(param1:int) : Boolean
      {
         return data.levelType && data.levelType.hasOwnProperty(param1);
      }
      
      public function updateEnergy(param1:int) : void
      {
         if(data)
         {
            data.energy += param1;
         }
      }
      
      public function getUserVo() : UserVO
      {
         var _loc7_:Number = NaN;
         var _loc9_:RoleConfigVO = null;
         var _loc1_:String = null;
         var _loc6_:SkillConfigVO = null;
         var _loc4_:Object = null;
         var _loc8_:int = 0;
         if(!this.userVo && this.data && this.data.role)
         {
            _loc7_ = Number(this.data.role.id);
            _loc9_ = ManModelManager.getIns().getManById(_loc7_,true);
            this.userVo = UserVO.buildFormConfigVo(_loc9_);
            this.userVo.ps = 1;
            this.userVo.equipments = new Equipment();
            this.userVo.updateKey();
            this.userVo.isMe = true;
            this.userVo.campId = 1;
            this.userVo.type = "role";
            this.userVo.setTakeSkill(-1,-1,"skill4");
            this.userVo.setTakeSkill(-1,-1,"skill5");
            this.userVo.setTakeSkill(-1,-1,"skill6");
            this.userVo.otherData = {};
         }
         var _loc2_:Object = this.roleData;
         for(_loc1_ in this.userVo.configVo.skills)
         {
            _loc6_ = this.userVo.configVo.skills[_loc1_];
            _loc6_.level = 0;
            for(var _loc3_:String in _loc2_.skill)
            {
               if(_loc6_.id == Number(_loc3_))
               {
                  _loc6_.level = _loc2_.skill[_loc3_];
                  SimpleTextLog.getIns().log2("初始化技能等级-",_loc6_.name,_loc6_.id,"=",_loc6_.level);
               }
            }
         }
         if(this.data.keyboard && this.data.keyboard.value)
         {
            this.userVo.setTakeSkill(-1,-1,"skill1");
            this.userVo.setTakeSkill(-1,-1,"skill2");
            this.userVo.setTakeSkill(-1,-1,"skill3");
            this.userVo.setTakeSkill(-1,-1,"skill4");
            this.userVo.setTakeSkill(-1,-1,"skill5");
            this.userVo.setTakeSkill(-1,-1,"skill6");
            this.userVo.setTakeSkill(-1,-1,"skill7");
            this.userVo.setTakeSkill(-1,-1,"skill8");
            this.userVo.setTakeSkill(-1,-1,"skill9");
            _loc4_ = this.data.keyboard.value;
            for(_loc1_ in _loc4_)
            {
               this.userVo.setTakeSkill(_loc4_[_loc1_],-1,_loc1_);
            }
         }
         var _loc5_:Array = ["atk","critical","dodge","guardian","hit","hpMax","lucky","level","phyDef","reHP"];
         _loc8_ = 0;
         while(_loc8_ < _loc5_.length)
         {
            this.userVo[_loc5_[_loc8_]] = _loc2_.attr[_loc5_[_loc8_]];
            _loc8_++;
         }
         this.userVo.hp = this.userVo.hpMax;
         this.userVo.otherData.passiveSkills = _loc2_.passiveSkills;
         this.userVo.otherData.skills = _loc2_.skills;
         return this.userVo;
      }
      
      public function updateKeyBoard(param1:Object) : void
      {
         this.data.keyboard = param1;
      }
      
      public function getMaxPlayerLevel() : int
      {
         return this.data.role.level;
      }
      
      public function get hasGetAllReward() : Boolean
      {
         var _loc4_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:Object = null;
         var _loc6_:Boolean = false;
         var _loc5_:Boolean = false;
         if(data && data.starReward)
         {
            _loc4_ = Unify.vos("ChapterRoleReward",false);
            _loc3_ = int(_loc4_.length);
            _loc2_ = 0;
            _loc1_ = 0;
            _loc8_ = 0;
            while(_loc8_ < _loc3_)
            {
               _loc7_ = _loc4_[_loc8_];
               _loc6_ = getHasReward(_loc7_.id);
               if(_loc6_)
               {
                  _loc2_++;
               }
               _loc5_ = getHasMoreWelfare(_loc7_.levelType);
               if(_loc5_)
               {
                  _loc1_++;
               }
               _loc8_++;
            }
            return _loc2_ == _loc1_;
         }
         return false;
      }
      
      public function getRed() : Object
      {
         var _loc10_:int = 0;
         var _loc9_:Object = null;
         var _loc1_:int = 0;
         var _loc8_:Boolean = false;
         var _loc6_:Boolean = false;
         var _loc7_:TaskDataVo = null;
         if(!data)
         {
            return {
               "isRed":false,
               "arr":[]
            };
         }
         var _loc2_:Array = [0,0,0,0];
         var _loc5_:Array = Unify.vos("ChapterRoleReward",false);
         var _loc4_:int = int(_loc5_.length);
         _loc10_ = 0;
         while(_loc10_ < _loc4_)
         {
            _loc9_ = _loc5_[_loc10_];
            _loc1_ = getStarNum();
            if(_loc1_ >= _loc9_.stars)
            {
               _loc8_ = getHasReward(_loc9_.id);
               _loc6_ = getHasMoreWelfare(_loc9_.levelType);
               if(_loc6_ && !_loc8_)
               {
                  _loc2_[0] = 1;
                  break;
               }
            }
            _loc10_++;
         }
         _loc5_ = Unify.vos("ChapterRoleTask");
         _loc4_ = int(_loc5_.length);
         _loc10_ = 0;
         while(_loc10_ < _loc4_)
         {
            _loc9_ = _loc5_[_loc10_];
            _loc7_ = TaskManager.getIns().getChapterData(_loc9_.id);
            if(_loc7_ && _loc7_.status == 2)
            {
               _loc2_[_loc9_.labelType] = 1;
            }
            _loc10_++;
         }
         var _loc3_:Boolean = false;
         _loc4_ = int(_loc2_.length);
         _loc10_ = 0;
         while(_loc10_ < _loc4_)
         {
            if(_loc2_[_loc10_] == 1)
            {
               _loc3_ = true;
            }
            _loc10_++;
         }
         return {
            "isRed":_loc3_,
            "arr":_loc2_
         };
      }
      
      public function getFabaoRed() : Object
      {
         var _loc10_:ChapterRoleMagicweaponVo = null;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc1_:Array = null;
         var _loc11_:Array = null;
         var _loc9_:Array = null;
         var _loc12_:int = 0;
         var _loc5_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:Object = {
            "red1":false,
            "red2":false
         };
         if(amulet)
         {
            _loc10_ = Unify.vo(amulet.id,"ChapterRoleMagicweapon");
            _loc4_ = int(amulet.level);
            if(_loc4_ < _loc10_.levelMax)
            {
               if(BagModelManager.getIns().getUseItemNumById(_loc10_.subType) >= _loc10_.count)
               {
                  _loc7_.red1 = true;
               }
            }
            _loc6_ = 101048124;
            _loc1_ = ChapterRoleManager.getIns().helperVo.redPromptTalentId.split(";");
            _loc11_ = ChapterRoleManager.getIns().helperVo.redPromptTalentLevel.split(";");
            _loc9_ = ChapterRoleManager.getIns().helperVo.redPromptTalentNum.split(";");
            _loc12_ = 0;
            while(_loc12_ < _loc1_.length)
            {
               _loc5_ = _loc1_[_loc12_].split(",");
               _loc3_ = 0;
               _loc4_ = int(_loc11_[_loc12_]);
               _loc2_ = int(_loc9_[_loc12_]);
               _loc8_ = 0;
               while(_loc8_ < _loc5_.length)
               {
                  _loc3_ += amulet.talent[Number(_loc5_[_loc8_])] || 0;
                  _loc8_++;
               }
               if(_loc3_ < _loc4_)
               {
                  if(BagModelManager.getIns().getUseItemNumById(_loc6_) >= _loc2_)
                  {
                     _loc7_.red2 = true;
                     break;
                  }
               }
               _loc12_++;
            }
         }
         return _loc7_;
      }
   }
}

