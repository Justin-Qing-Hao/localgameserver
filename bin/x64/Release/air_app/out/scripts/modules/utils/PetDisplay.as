package modules.utils
{
   import flash.display.DisplayObjectContainer;
   import models.vo.pet.PetFacadeVo;
   import models.vo.pet.PetInfoVo;
   import modules.basic.BasicView;
   import viewers.component.ManDisplay;
   
   public class PetDisplay extends BasicView
   {
      
      private var roleDisplay:ManDisplayPet;
      
      private var petInfoVo:PetInfoVo;
      
      private var petFacadeVo:PetFacadeVo;
      
      public var isStop:Boolean = false;
      
      private var onlyPet:Boolean;
      
      public function PetDisplay()
      {
         super();
      }
      
      public function removePet() : void
      {
         var _loc1_:DisplayObjectContainer = null;
         if(roleDisplay)
         {
            _loc1_ = roleDisplay.gameObject.parent;
            if(_loc1_)
            {
               _loc1_.removeChild(roleDisplay.gameObject);
            }
            roleDisplay.Destroy();
            roleDisplay = null;
         }
      }
      
      private function createPet() : void
      {
         removePet();
         roleDisplay = new ManDisplayPet(petInfoVo,petFacadeVo,this.onlyPet);
         this.addChild(roleDisplay.gameObject);
         roleDisplay.userMan;
         if(roleDisplay.userMan)
         {
            this.initCom();
         }
         else
         {
            roleDisplay.backUserManFun = backUserManFun;
         }
      }
      
      public function backUserManFun(param1:*) : void
      {
         if(param1)
         {
            this.initCom();
         }
      }
      
      protected function initCom() : void
      {
         if(isStop)
         {
            roleDisplay.animator.Stop();
         }
      }
      
      public function create(param1:PetInfoVo, param2:Boolean = false) : void
      {
         this.petInfoVo = param1;
         this.onlyPet = param2;
         this.createPet();
      }
      
      public function changeFacade(param1:PetFacadeVo) : void
      {
         this.petFacadeVo = param1;
      }
      
      public function manDisplay() : ManDisplay
      {
         return roleDisplay;
      }
      
      override public function dispose() : void
      {
         removePet();
         petInfoVo = null;
         petFacadeVo = null;
      }
   }
}

import com.wdcgame.engine.managers.ResourceManager;
import com.wdcgame.engine.model.ResourceVO;
import models.vo.pet.PetFacadeVo;
import models.vo.pet.PetInfoVo;
import models.vo.pet.PetItemVo;
import viewers.component.ManDisplay;

class ManDisplayPet extends ManDisplay
{
   
   protected var petInfoVo:PetInfoVo;
   
   protected var petFacadeVo:PetFacadeVo;
   
   private var onlyPet:Boolean;
   
   public function ManDisplayPet(param1:PetInfoVo, param2:PetFacadeVo, param3:Boolean = false)
   {
      this.petInfoVo = param1;
      this.petFacadeVo = param2;
      this.onlyPet = param3;
      super(param1.petItemVo.id,param1.uservo,0,0);
   }
   
   override protected function getResVo(param1:Number) : ResourceVO
   {
      var _loc2_:int = int(petFacadeVo ? resourceId : petInfoVo.getResourceId(this.onlyPet));
      return ResourceManager.getIns().getResourceByID(_loc2_);
   }
   
   protected function get resourceId() : int
   {
      var _loc2_:int = -1;
      var _loc3_:PetFacadeVo = petFacadeVo;
      var _loc1_:PetItemVo = petInfoVo.petItemVo;
      if(onlyPet || petInfoVo.isPet)
      {
         _loc2_ = _loc1_.sex == 1 ? _loc3_.petResource_male : _loc3_.petResource_female;
      }
      else
      {
         _loc2_ = _loc1_.sex == 1 ? _loc3_.horseResource_male : _loc3_.horseResource_female;
      }
      return _loc2_;
   }
}
