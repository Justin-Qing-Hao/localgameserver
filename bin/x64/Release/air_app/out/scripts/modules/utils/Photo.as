package modules.utils
{
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.display.Sprite;
   import models.vo.module.CollectPhotoVo;
   import org.moon.basic.BasicUI;
   
   public class Photo extends IconLoad
   {
      
      private var vo:CollectPhotoVo;
      
      private var petDisplay:PetDisplay = new PetDisplay();
      
      public function Photo()
      {
         petDisplay.isStop = true;
         var _loc1_:Sprite = BasicUI.getRect(480,300);
         this.addChild(_loc1_);
         this.mask = _loc1_;
         super();
      }
      
      public function setData(param1:CollectPhotoVo) : void
      {
         this.vo = param1;
         petDisplay.removePet();
         load(getIconUrlByType("photo",param1.iconId));
      }
      
      public function setPet(param1:Object) : void
      {
         petDisplay.x = vo.posPet[0];
         petDisplay.y = vo.posPet[1];
         this.addChild(petDisplay);
         petDisplay.create(PetHorseManager.getIns().getPetInfoVoByData(param1),true);
      }
      
      public function resetScale() : void
      {
         this.scaleX = this.scaleY = 1;
      }
      
      public function setScaleMin() : void
      {
         this.scaleX = this.scaleY = 0.34;
      }
      
      public function setScale(param1:Number) : void
      {
         this.scaleX = this.scaleY = param1;
      }
      
      public function setIsGray(param1:Boolean) : void
      {
         this.imageIsGray(this,param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(petDisplay)
         {
            petDisplay.dispose();
            petDisplay = null;
         }
      }
   }
}

