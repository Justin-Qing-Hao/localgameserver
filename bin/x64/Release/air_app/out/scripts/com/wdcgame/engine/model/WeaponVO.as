package com.wdcgame.engine.model
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.utils.VoBasic;
   
   public class WeaponVO extends VoBasic
   {
      
      private var _loading:Boolean;
      
      public var config:WeaponConfigVO;
      
      public var cd:int;
      
      public var ammo:int;
      
      public var clip:int;
      
      public function WeaponVO()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         this.config = param1 as WeaponConfigVO;
         this.ammo = config.ammo;
         this.clip = config.clip;
      }
      
      public function Fire() : Boolean
      {
         if(this.ammo == 0)
         {
            return false;
         }
         this.ammo--;
         if(this.ammo == 0)
         {
            ReLoad();
         }
         return true;
      }
      
      public function ReLoad() : void
      {
         if(_loading)
         {
            return;
         }
         trace("ReLoad : ");
         _loading = true;
         GameFrame.juggler.delayCall(reloadComplete,this.config.reloadTime);
      }
      
      private function reloadComplete() : void
      {
         trace("reloadComplete : ");
         _loading = false;
         this.ammo = this.config.ammo;
         this.clip--;
      }
   }
}

