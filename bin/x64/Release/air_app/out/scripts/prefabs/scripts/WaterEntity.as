package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import models.managers.ModelManager;
   import models.vo.PetUserVO;
   
   public class WaterEntity extends ComponentBase
   {
      
      private var objectVo:ObjectVO;
      
      private var body:RigidBody;
      
      private var _mans:Array = [];
      
      public function WaterEntity(param1:ObjectVO)
      {
         this.objectVo = param1;
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.body = this.gameObject.getComponent(RigidBody) as RigidBody;
      }
      
      override public function OnFluidEnter(param1:Collision2D) : void
      {
         var _loc6_:CharEntity = null;
         var _loc2_:Boolean = false;
         var _loc5_:String = null;
         var _loc4_:ManConfigVO = null;
         var _loc3_:PetUserVO = null;
         super.OnFluidEnter(param1);
         if(this.body == param1.body)
         {
            _loc6_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
            if(_loc6_)
            {
               if(_loc6_.onWater)
               {
                  return;
               }
               _loc6_.onWater = true;
               _loc6_.waterScreenRange = this.body.body.bounds;
            }
            if(param1.otherGameObject.tags.indexOf("player") > -1)
            {
               if(_loc6_)
               {
                  _loc2_ = true;
                  if(this.objectVo.properties.hasOwnProperty("showEff"))
                  {
                     _loc2_ = Boolean(this.objectVo.properties.showEff);
                  }
                  if(_loc2_)
                  {
                     _loc5_ = "enterwater";
                     if(this.objectVo.properties.hasOwnProperty("assetLink"))
                     {
                        _loc5_ = this.objectVo.properties.assetLink;
                     }
                     GameFrame.scene.addChild(ModelManager.getWaterEffectAll(_loc6_.GetPosition().clone(),_loc5_).display);
                  }
                  this._mans.push(_loc6_);
               }
            }
            if(param1.otherGameObject.tags.indexOf("horse") > -1)
            {
               _loc6_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
               if(_loc6_)
               {
                  _loc4_ = _loc6_.manConfig;
                  if(_loc4_)
                  {
                     if(_loc4_.moveType == 2)
                     {
                        _loc3_ = _loc6_.userVo as PetUserVO;
                        _loc3_.endurance = 0;
                     }
                  }
               }
            }
         }
      }
      
      override public function OnFluidExit(param1:Collision2D) : void
      {
         var _loc3_:CharEntity = null;
         var _loc2_:int = 0;
         super.OnFluidExit(param1);
         if(this.body == param1.body)
         {
            _loc3_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
            if(_loc3_)
            {
               _loc3_.onWater = false;
               _loc3_.waterScreenRange = null;
            }
            _loc2_ = this._mans.indexOf(_loc3_);
            if(_loc2_ > -1)
            {
               this._mans.splice(_loc2_,1);
            }
            if(param1.otherGameObject.tags.indexOf("player") > -1)
            {
            }
         }
      }
      
      public function RemoveMans() : void
      {
         var _loc2_:int = 0;
         var _loc1_:CharEntity = null;
         _loc2_ = 0;
         while(_loc2_ < this._mans.length)
         {
            _loc1_ = this._mans[_loc2_];
            if(_loc1_)
            {
               _loc1_.onWater = false;
               _loc1_.waterScreenRange = null;
            }
            _loc2_++;
         }
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      private function buildWater() : void
      {
      }
   }
}

