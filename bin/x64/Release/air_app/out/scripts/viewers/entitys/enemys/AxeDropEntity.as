package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ManModelManager;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.Map;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.RoleConfigVO;
   import com.wdcgame.engine.model.proxy.ResourceProxy;
   import com.wdcgame.engine.nape.Nape;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.display.Sprite;
   import nape.phys.Material;
   
   public class AxeDropEntity extends ComponentBase
   {
      
      private var charId:int;
      
      public function AxeDropEntity(param1:int)
      {
         super();
         this.charId = param1;
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         var _loc3_:RigidBody = null;
         var _loc8_:RoleConfigVO = null;
         var _loc6_:ResourceVO = null;
         var _loc9_:String = null;
         var _loc7_:ManResourceVO = null;
         var _loc13_:Number = NaN;
         var _loc2_:Object = null;
         var _loc10_:GameObject = null;
         var _loc11_:Shape = null;
         var _loc4_:Shape = null;
         var _loc16_:BitmapData = null;
         var _loc12_:Vector2D = null;
         var _loc5_:RigidBody = null;
         var _loc14_:Material = null;
         var _loc15_:Sprite = null;
         super.OnCollisionEnter(param1);
         if(param1.otherGameObject && param1.otherGameObject.tags.indexOf("ground") > -1)
         {
            _loc3_ = this.gameObject.getComponent(RigidBody) as RigidBody;
            _loc8_ = ManModelManager.getIns().getManById(this.charId);
            _loc6_ = ResourceProxy.getConfigById(_loc8_.resourceId);
            _loc9_ = _loc6_.getManNormalURL();
            _loc7_ = ManResourceManager.getIns().getResourceByURL(_loc9_);
            _loc13_ = 5;
            if(_loc8_.custom && typeof _loc8_.custom == "string")
            {
               _loc2_ = JSON.parse(_loc8_.custom as String);
               _loc8_.custom = _loc2_.s;
            }
            if(_loc8_.custom && _loc8_.custom.hasOwnProperty("axeSurvivalTime"))
            {
               _loc13_ = Number(_loc8_.custom.axeSurvivalTime);
            }
            _loc10_ = new GameObject();
            _loc10_.zSort = 500;
            _loc11_ = _loc7_.dragonFactory.getTextureDisplay("axe_black") as Shape;
            _loc4_ = _loc7_.dragonFactory.getTextureDisplay("axe") as Shape;
            _loc16_ = new BitmapData(_loc11_.width,_loc11_.height,true,0);
            _loc16_.draw(_loc11_);
            _loc12_ = _loc3_.position.clone();
            _loc12_.x = _loc12_.x - 80;
            _loc12_.y -= 100;
            _loc5_ = Nape.Ins.shapeFactory.createTerr(_loc16_,_loc12_.x,_loc12_.y,"st",20,6);
            _loc5_.collisionGroup = 512;
            _loc5_.addCbTypes(CBTypes.floorCbType);
            _loc14_ = new Material();
            _loc14_.dynamicFriction = 1;
            _loc14_.staticFriction = 2;
            _loc5_.material = _loc14_;
            if(!_loc3_)
            {
            }
            _loc15_ = new Sprite();
            _loc15_.addChild(_loc4_);
            _loc4_.x -= _loc4_.width / 2;
            _loc4_.y -= _loc4_.height / 2;
            _loc4_.y -= 16;
            _loc10_.addComponent(new AxeEntity(_loc13_));
            _loc10_.addComponent(_loc5_);
            _loc10_.addChild(_loc15_);
            _loc10_.Awake();
            GameFrame.scene.addChild(_loc10_);
            _loc10_.start();
            Map.getIns().addFloor(_loc5_);
            this.gameObject.Destroy();
            trace(_loc7_);
         }
      }
   }
}

