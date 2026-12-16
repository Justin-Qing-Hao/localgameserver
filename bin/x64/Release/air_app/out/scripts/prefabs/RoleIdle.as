package prefabs
{
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import org.moon.TextManager;
   import prefabs.scripts.ManEntity;
   
   public class RoleIdle extends PrefabBasic
   {
      
      private var userVo:UserVO;
      
      public function RoleIdle(param1:ObjectVO)
      {
         if(param1.properties.useData)
         {
            this.userVo = param1.properties.userVo || UserModelManager.getIns().playerUserVo1;
         }
         else
         {
            this.userVo = UserModelManager.getIns().playerUserVo1;
         }
         this.userVo.Init();
         param1.properties["collisionGroup"] = 1;
         param1.properties["body"] = true;
         param1.properties["active"] = true;
         param1.properties["bodyType"] = "dy";
         param1.properties["shapeType"] = "Circle";
         param1.properties["manId"] = this.userVo.charId;
         param1.properties["dres"] = param1.properties["manId"];
         param1.properties["allowRotation"] = false;
         param1.properties["aiId"] = 0;
         param1.properties["aiId"] = 0;
         param1.width = param1.height = 2;
         super(param1);
      }
      
      override protected function hasAssetReady() : Boolean
      {
         if(objectVo.properties.useData)
         {
            return true;
         }
         return super.hasAssetReady();
      }
      
      override protected function inInit() : void
      {
         super.inInit();
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         this.rigidBody.body.isBullet = true;
         this.rigidBody.addCircleCollider(20,0,-20);
         this.rigidBody.addCollisionMask(2);
         var _loc2_:ManEntity = new ManEntity(false,this.manConfig,null,false,false,this.userVo.campId);
         _loc2_.setSummon(null);
         _loc2_.onGround = true;
         _loc2_.userVo = this.userVo;
         _loc2_.jumpForce = this.manConfig.jumpSpeed1;
         this.gameObject.addComponent(_loc2_);
         var _loc1_:* = 16776960;
         if(_loc2_.userVo.isMe == false)
         {
            _loc1_ = 16777215;
         }
         _loc2_.isRoleIdle = true;
         this.gameObject.mouseEnabled = this.gameObject.mouseChildren = false;
         _loc2_.ShowName(_loc1_,TextManager.fonts[TextManager.fontName],-140);
         this.userVo = null;
      }
   }
}

