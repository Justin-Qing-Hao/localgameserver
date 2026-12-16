package prefabs
{
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.res.ManResBundle;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.ywxgame.models.manager.PwcManager;
   import com.ywxgame.models.manager.ScreenManManager;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import models.vo.module.PetBadgeVo;
   import modules.utils.Unify;
   import nape.phys.Material;
   import org.moon.TextManager;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.RoleTownEntity;
   import viewers.component.IconBase;
   
   public class PetTown extends PrefabBasic
   {
      
      private var uservo:UserVO;
      
      private var char:ManEntity;
      
      private var summonSkill:SkillParam;
      
      public function PetTown(param1:ObjectVO, param2:UserVO, param3:SkillParam, param4:Object, param5:Boolean = true)
      {
         this.summonSkill = param3;
         this.uservo = param2;
         super(param1);
         char = new RoleTownEntity(false,param2.configVo,null,false,false,1);
         char.userVo = this.uservo;
         this.gameObject.SetUserVo(this.uservo);
         char.userVo.type = "pet";
         char.userVo.campId = 1;
         char.setSummon(param3);
      }
      
      override protected function hasAssetReady() : Boolean
      {
         return false;
      }
      
      override protected function loadAsset() : void
      {
         var _loc4_:ResourceVO = null;
         var _loc1_:PetUserVO = null;
         var _loc5_:int = 0;
         var _loc3_:ManResBundle = new ManResBundle(onReady2,null,null);
         var _loc2_:Array = [];
         _loc4_ = ResourceManager.getIns().getResourceByID(this.uservo.configVo.resourceId);
         if(PetUserVO(this.uservo).sex == 2)
         {
            _loc4_ = ResourceManager.getIns().getResourceByID(PetConfigVO(this.uservo.configVo).resource_female);
         }
         _loc4_ = PetUserVO(this.uservo).getResourceVo();
         _loc4_ = _loc4_.clone();
         _loc4_.battle = null;
         _resvo = _loc4_;
         _loc2_.push(_loc4_);
         _loc2_ = _loc2_.concat(getr(this.uservo.configVo));
         _loc1_ = PetUserVO(this.uservo).horseUserVo;
         if(_loc1_ && this.uservo.isMe)
         {
            _loc4_ = ResourceManager.getIns().getResourceByID(_loc1_.configVo.resourceId);
            if(PetUserVO(_loc1_).sex == 2)
            {
               _loc4_ = ResourceManager.getIns().getResourceByID(PetConfigVO(_loc1_.configVo).resource_female);
            }
            _loc4_ = _loc1_.getResourceVo();
            _loc2_.push(_loc4_);
            _loc2_ = _loc2_.concat(getr(_loc1_.configVo));
         }
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc5_];
            _loc3_.Add(_loc4_);
            _loc5_++;
         }
         _loc3_.start();
      }
      
      private function getr(param1:ManConfigVO) : Array
      {
         return [];
      }
      
      override protected function getAssetUrl() : String
      {
         return _resvo.getManNormalURL();
      }
      
      override protected function onReady2() : void
      {
         manres = ManResourceManager.getIns().getResourceByURL(getAssetUrl());
         super.onReady2();
      }
      
      override protected function inInit() : void
      {
         var _loc2_:ManResourceVO = null;
         super.inInit();
         gameObject.screenRangeConfigVo = BattleModelManager.getIns().levelInfo.Config.screenStart[BattleModelManager.getIns().levelInfo.nowScreen - 1];
         gameObject.tag = "monster";
         rigidBody.allowRotation = false;
         this.rigidBody.material = Material.ice();
         if(manConfig.bodySize <= 0)
         {
            manConfig.bodySize = 20;
         }
         if(manConfig.bodyRec == null)
         {
            manConfig.bodyRec = new Rectangle(0,-60,40,60);
         }
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         rigidBody.addCircleCollider(manConfig.bodySize,0,-manConfig.bodySize);
         rigidBody.addCollisionMask(256);
         rigidBody.addCollisionMask(65536);
         rigidBody.addCollisionMask(512);
         rigidBody.addCollisionMask(1024);
         rigidBody.addCollisionMask(8192);
         rigidBody.gravMass = 0;
         if(manConfig.collisionWall == false)
         {
            rigidBody.removeCollisionMask(1024);
         }
         gameObject.addComponent(char);
         this.gameObject.moveType = 2;
         var _loc1_:ManResourceVO = manres;
         if(_resvo.resourceType == 31)
         {
            _loc2_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(manConfig.id).getManBattleURL());
            _loc1_ = _loc2_;
         }
         char.ShowShade();
      }
      
      override protected function endInit() : void
      {
         var color:uint;
         var yy:int;
         var pid:Number;
         var vo:PetBadgeVo;
         var url:String;
         super.endInit();
         char.ToPlayIdle();
         color = 16776960;
         if(PetUserVO(this.uservo).playerUserVo.isMe == false)
         {
            color = 16777215;
            gameObject.visible = ModelManager.getIns().isTownCityShowOtherPlayer;
            if(ScreenManManager.getIns().isShowPet == false)
            {
               this.gameObject.visible = false;
               char.removePetelf();
            }
         }
         yy = -this.ani.Display.height - 20;
         char.ShowName(color,TextManager.fonts[TextManager.fontName],yy,this.uservo.name);
         pid = int(PetUserVO(this.uservo).petBadge);
         if(this.uservo.userId == UserModelManager.getIns().getCurretPlayerInfo().uid)
         {
            pid = parseFloat(PwcManager.getIns().curBadge);
         }
         pid;
         if(pid > 0)
         {
            vo = Unify.vo(pid,"PetBadge");
            url = AssetsURL.getIconUrl(vo.icon);
            char.ShowPetBadge(new IconBase(url,function():void
            {
               char.UpdatePetBadgePositon();
            },null,false),yy);
         }
      }
   }
}

