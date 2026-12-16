package models.managers
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import flash.utils.Dictionary;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.module.ItemVoManager;
   
   public class PetModelManamger extends Singleton
   {
      
      private var _mansDict:Dictionary = new Dictionary();
      
      private var _userPets:Vector.<PetUserVO> = new Vector.<PetUserVO>();
      
      public function PetModelManamger()
      {
         super();
      }
      
      public static function getIns() : PetModelManamger
      {
         return Singleton.getIns(PetModelManamger);
      }
      
      public function getPetById(param1:int, param2:Boolean = false, param3:Object = null) : RoleConfigVO
      {
         var _loc5_:RoleConfigVO = null;
         var _loc4_:RoleConfigVO = null;
         if(param2 == false)
         {
            _loc5_ = _mansDict[param1];
         }
         if(!_loc5_)
         {
            if(param3)
            {
               _loc4_ = CGModelManager.getIns().getConfigVoById(param1,"Pet",param3 as String) as RoleConfigVO;
            }
            else
            {
               _loc4_ = ItemVoManager.getIns().getConfigVoById(param1,"Pet",param2) as RoleConfigVO;
            }
            if(!_loc4_)
            {
               SimpleTextLog.getIns().log2("找不到Pet=" + param1);
            }
            if(_loc4_)
            {
               if(param2 == false)
               {
                  _mansDict[param1] = _loc4_;
               }
               return _loc4_;
            }
         }
         return _loc5_;
      }
      
      public function getMyFight(param1:int) : PetUserVO
      {
         var _loc2_:PetUserVO = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _userPets.length)
         {
            if(_userPets[_loc3_].fightStatus == param1 - 1)
            {
               _loc2_ = _userPets[_loc3_];
               if(!_loc2_.petUserVo)
               {
                  break;
               }
               _loc2_ = null;
            }
            _loc3_++;
         }
         if(_loc2_)
         {
            _loc2_.ps = param1;
         }
         return _loc2_;
      }
      
      public function getHasHorse(param1:Number, param2:int) : GameObject
      {
         var _loc4_:* = null;
         var _loc3_:Boolean = false;
         return GameObject.FindGameObjectByName(createName(param1,param2));
      }
      
      public function createName(param1:Number, param2:int) : String
      {
         return "pet_" + param1 + "_" + param2;
      }
      
      public function addPet(param1:PetUserVO, param2:Boolean = true) : void
      {
         if(param2)
         {
            param1.userId = UserModelManager.getIns().playerUserVo1.userId;
            if(param1.petUserVo != null)
            {
               param1.isMe = true;
            }
         }
         _userPets.push(param1);
      }
      
      public function removePet(param1:PetUserVO) : void
      {
         var _loc2_:int = _userPets.indexOf(param1);
         if(_loc2_ > -1)
         {
            _userPets.splice(_loc2_,1);
         }
      }
      
      public function getMyPets() : Vector.<PetUserVO>
      {
         return _userPets;
      }
      
      public function createTestPetUserVo(param1:int) : PetUserVO
      {
         var _loc3_:PetConfigVO = getPetById(param1) as PetConfigVO;
         var _loc2_:Object = _loc3_.cloneToObject();
         _loc2_.charId = _loc3_.id;
         return UserModelManager.getIns().BuildUserVoByObject(_loc2_,1,0,"pet",1,"pet") as PetUserVO;
      }
      
      public function init() : void
      {
         _userPets.length = 0;
      }
   }
}

