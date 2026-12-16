package models.vo.pet
{
   import com.ywxgame.models.manager.PetHorseManager;
   import models.constants.ResistType;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PowerAttributeVo;
   import models.vo.players.ItemVo;
   import modules.utils.Unify;
   
   public class PetItemVo extends ItemVo
   {
      
      public var charId:int;
      
      public var nickName:String = "";
      
      public var userName:String = "";
      
      public var petEXP:int;
      
      public var hpQualification:int;
      
      public var reHpQualification:int;
      
      public var atkQualification:int;
      
      public var defQualification:int;
      
      public var capacity:int;
      
      public var bone:int;
      
      public var physical:int;
      
      public var boneProgress:Object;
      
      public var physicalProgress:Object;
      
      public var capacityProgress:Object;
      
      public var boneMin:int;
      
      public var physicalMin:int;
      
      public var capacityMin:int;
      
      public var fosterList:Array;
      
      public var fosters:Array;
      
      public var sex:int;
      
      public var roost:int;
      
      public var grow:int;
      
      public var character:int;
      
      private var _fightStatus:int = -1;
      
      public var skill:Object = {};
      
      public var aoyiSkill:Object = {};
      
      public var switchAble:Boolean;
      
      public var petPerks:Object = {};
      
      public var equipments:Object;
      
      public var fightPower:Number;
      
      public var isTeam:Boolean;
      
      public var isPTTeam:Boolean;
      
      public var isPwceam:Boolean;
      
      public var facadeId:Number;
      
      public var showFace:Number = 1;
      
      public function PetItemVo()
      {
         super();
      }
      
      public function get fightStatus() : int
      {
         return _fightStatus;
      }
      
      public function set fightStatus(param1:int) : void
      {
         _fightStatus = param1;
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         charId = id;
         fosters = [physicalProgress ? physicalProgress.level : 0,boneProgress ? boneProgress.level : 0,capacityProgress ? capacityProgress.level : 0];
         physicalMin = physical - fosters[0];
         boneMin = bone - fosters[1];
         capacityMin = capacity - fosters[2];
         setpetPerks();
      }
      
      private function setpetPerks() : void
      {
         var _loc2_:String = null;
         var _loc3_:PetPerksVo = null;
         for(var _loc1_:String in skill.passivity)
         {
            _loc2_ = _loc1_ + "_" + skill.passivity[_loc1_];
            _loc3_ = PetHorseManager.getIns().getSkillVoById(_loc2_) as PetPerksVo;
            petPerks[_loc3_.attributeT1] = Math.floor(_loc3_.attributeV1 + _loc3_.boneValue * bone);
         }
      }
      
      public function getFosterByIndex(param1:int) : String
      {
         if(fosters == null)
         {
            return "";
         }
         var _loc2_:int = int(fosters[param1]);
         if(_loc2_ == 0)
         {
            return "";
         }
         return "（+" + _loc2_ + "）";
      }
      
      public function get fosterTotalValue() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < fosters.length)
         {
            _loc1_ += fosters[_loc2_];
            _loc2_++;
         }
         return _loc1_;
      }
      
      override protected function get addVo() : Object
      {
         if(_addVo == null)
         {
            _addVo = ItemVoManager.getIns().getConfigVoById(id);
         }
         return _addVo;
      }
      
      public function get isFight() : Boolean
      {
         return fightStatus >= 0;
      }
      
      public function get petName() : String
      {
         if(nickName != "")
         {
            return Unify.getSimpleString(nickName);
         }
         return name;
      }
      
      public function get resistLevel() : Object
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:int = 0;
         var _loc5_:String = null;
         var _loc8_:PetPerksVo = null;
         var _loc4_:Object = {};
         var _loc2_:Object = skill.passivity;
         if(_loc2_)
         {
            _loc7_ = 0;
            while(_loc7_ < ResistType.Types.length)
            {
               for(var _loc6_:String in _loc2_)
               {
                  _loc3_ = int(_loc2_[_loc6_]);
                  _loc1_ = Number(_loc6_);
                  _loc5_ = _loc1_ + "_" + 1;
                  _loc8_ = PetHorseManager.getIns().getSkillVoById(_loc5_) as PetPerksVo;
                  if(_loc8_.attributeT1 == ResistType.Types[_loc7_])
                  {
                     _loc4_[_loc8_.attributeT1] = _loc3_;
                  }
               }
               _loc7_++;
            }
         }
         return _loc4_;
      }
      
      public function get resistFight() : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:Object = resistLevel;
         var _loc5_:PowerAttributeVo = Unify.vo(2,"PowerAttribute");
         for(var _loc4_:String in _loc1_)
         {
            _loc3_ = _loc1_[_loc4_] - 1;
            _loc2_ += Number(_loc5_.resistLevPower[_loc3_]) + Number(_loc5_.resistLevPowerIndex[_loc3_]) * bone;
         }
         return _loc2_;
      }
   }
}

