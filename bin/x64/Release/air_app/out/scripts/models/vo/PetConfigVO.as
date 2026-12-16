package models.vo
{
   import com.wdcgame.engine.actions.man.ActionState;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   
   public class PetConfigVO extends RoleConfigVO
   {
      
      public var type:int;
      
      public var catchDifficulty:int;
      
      public var babyDifficulty:int;
      
      public var grow:int;
      
      public var sort:int;
      
      public var evolveLevel:int;
      
      public var evolveProp:int;
      
      public var devPetId:int;
      
      public var proType:int;
      
      public var capacity:String;
      
      public var bone:String;
      
      public var wakan:String;
      
      public var capacityMax:int;
      
      public var boneMax:int;
      
      public var wakanMax:int;
      
      public var skillProbability:String;
      
      public var levelUpSkillProbability:Number;
      
      public var hpQualification:String;
      
      public var reHpQualification:String;
      
      public var atkQualification:String;
      
      public var defQualification:String;
      
      public var skillId:String;
      
      public var devSkillId:String;
      
      public var petHeadIcon:String;
      
      public var hpQuaMax:int;
      
      public var reHpQuaMax:int;
      
      public var atkQuaMax:int;
      
      public var defQuaMax:int;
      
      public var xMove:Number;
      
      public var aoyiTrainMax:int;
      
      public var aoyiItemId:int;
      
      public var part:String;
      
      public var skillIds:String;
      
      public var switchId:Number;
      
      public var petSkillStudyId:int;
      
      public var resource_male:int;
      
      public var resource_female:int;
      
      public var physical:String;
      
      public var roost:int;
      
      public var collectGood:int;
      
      public var superEvolve:int;
      
      public var facadeId:Array;
      
      public var originalFacadeId:Number = -1;
      
      public var hetiId:Number = 0;
      
      public var series:Number;
      
      public function PetConfigVO()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:SkillConfigVO = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         super.buildFromObject(param1);
         if(hpQualification)
         {
            hpQuaMax = int(hpQualification.split(";")[1]);
         }
         if(reHpQualification)
         {
            reHpQuaMax = int(reHpQualification.split(";")[1]);
         }
         if(atkQualification)
         {
            atkQuaMax = int(atkQualification.split(";")[1]);
         }
         if(defQualification)
         {
            defQuaMax = int(defQualification.split(";")[1]);
         }
         if(param1.hasOwnProperty("skills"))
         {
            skillIds = param1.skills;
         }
         var _loc6_:int = 0;
         if(param1.hasOwnProperty("skills"))
         {
            _loc5_ = String(param1.skills).split(";");
            if(_loc5_.length == 1 && _loc5_[0] == "")
            {
               _loc5_.length = 0;
            }
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               _loc3_ = int(_loc5_[_loc6_]);
               _loc2_ = SkillProxy.getConfigById(_loc3_);
               if(!_loc2_)
               {
                  throw new Error("skill表找不到=" + _loc3_);
               }
               _loc4_ = _loc2_.actionName;
               if(!_loc4_)
               {
                  _loc4_ = String(_loc3_);
               }
               if(_loc2_)
               {
                  this.buildSkills(_loc2_,_loc4_);
               }
               _loc6_++;
            }
         }
         _loc6_ = 0;
         while(_loc6_ < ActionState.ATTACK_NAMES.length)
         {
            _loc4_ = ActionState.ATTACK_NAMES[_loc6_];
            if(this.hasOwnProperty(_loc4_))
            {
               _loc3_ = int(this[_loc4_]);
               _loc2_ = SkillProxy.getConfigById(_loc3_);
               if(_loc2_)
               {
                  this.buildSkills(_loc2_,_loc4_);
               }
            }
            _loc6_++;
         }
         _loc4_ = "appearSkill";
         if(this.hasOwnProperty(_loc4_))
         {
            _loc3_ = int(this[_loc4_]);
            _loc2_ = SkillProxy.getConfigById(_loc3_);
            if(_loc2_)
            {
               this.buildSkills(_loc2_,"appear");
            }
         }
         _loc4_ = "dieSkill";
         if(this.hasOwnProperty(_loc4_))
         {
            _loc3_ = int(this[_loc4_]);
            _loc2_ = SkillProxy.getConfigById(_loc3_);
            if(_loc2_)
            {
               this.buildSkills(_loc2_,"dead");
            }
         }
         _loc4_ = "protectSkill";
         if(this.hasOwnProperty(_loc4_))
         {
            _loc3_ = int(this[_loc4_]);
            _loc2_ = SkillProxy.getConfigById(_loc3_);
            if(_loc2_)
            {
               this.buildSkills(_loc2_,"protect");
            }
         }
         _loc4_ = "aoyiSkill";
         if(this.hasOwnProperty(_loc4_))
         {
            _loc3_ = int(this[_loc4_]);
            _loc2_ = SkillProxy.getConfigById(_loc3_);
            if(_loc2_)
            {
               this.buildSkills(_loc2_,"aoyiSkill");
            }
         }
         if(!this.name)
         {
            throw new Error();
         }
         if(!this.resourceId)
         {
            throw new Error();
         }
      }
      
      protected function reName() : void
      {
      }
      
      override public function clone() : RoleConfigVO
      {
         var _loc3_:PetConfigVO = new PetConfigVO();
         var _loc2_:Object = this.cloneToObject();
         _loc3_.buildFromObject(_loc2_);
         for(var _loc1_:String in this.skills)
         {
            if(this.skills[_loc1_])
            {
               _loc3_.skills[_loc1_] = this.skills[_loc1_].clone();
            }
         }
         return _loc3_;
      }
   }
}

