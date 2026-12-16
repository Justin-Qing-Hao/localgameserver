package prefabs
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.AttackRecViewControl;
   import com.wdcgame.engine.entitys.ViewRecControl;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.HBRigidBody;
   import com.wdcgame.engine.res.ManResBundle;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.ywxgame.models.manager.EventManager;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.ModelManager;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import nape.phys.Material;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   import viewers.container.BattleMapBase;
   import viewers.entitys.enemys.E20806;
   import viewers.entitys.enemys.E9003;
   
   public class Pet extends PrefabBasic
   {
      
      private var uservo:UserVO;
      
      private var summonSkill:SkillParam;
      
      private var _assurl:String;
      
      private var otherData:Object;
      
      public function Pet(param1:ObjectVO, param2:UserVO, param3:SkillParam, param4:Object, param5:Boolean = true)
      {
         this.summonSkill = param3;
         if(BattleModelManager.closePetAI)
         {
            param1.properties["aiId"] = 0;
         }
         this.otherData = param4;
         this.uservo = param2;
         super(param1);
         this.gameObject.SetUserVo(this.uservo);
      }
      
      override protected function hasAssetReady() : Boolean
      {
         return false;
      }
      
      override protected function loadAsset() : void
      {
         var _loc3_:int = 0;
         var _loc1_:PetUserVO = null;
         var _loc4_:ManResBundle = new ManResBundle(onReady2,null,null);
         var _loc2_:Array = [];
         var _loc5_:Array = [];
         _loc3_ = this.uservo.configVo.resourceId;
         if(this.uservo is PetUserVO && PetUserVO(this.uservo).sex == 2)
         {
            _loc3_ = int(PetConfigVO(this.uservo.configVo).resource_female);
         }
         var _loc6_:ResourceVO = ResourceManager.getIns().getResourceByID(_loc3_);
         if(this.uservo is PetUserVO)
         {
            _loc6_ = PetUserVO(this.uservo).getResourceVo();
         }
         _assurl = _loc6_.getManNormalURL();
         _resvo = _loc6_;
         if(this.uservo.isPetPk || this.uservo.isAllReady())
         {
            this.onReady2();
            return;
         }
         _loc2_.push(_loc6_);
         _loc2_ = _loc2_.concat(getr(this.uservo.configVo));
         if(this.uservo is PetUserVO)
         {
            this.uservo.Id = UserVOBase.getEID();
            _loc1_ = PetUserVO(this.uservo).horseUserVo;
            if(_loc1_)
            {
               _loc3_ = _loc1_.configVo.resourceId;
               if(PetUserVO(_loc1_).sex == 2)
               {
                  _loc3_ = int(PetConfigVO(_loc1_.configVo).resource_female);
               }
               _loc6_ = _loc1_.getResourceVo();
               _loc2_.push(_loc6_);
               _loc2_ = _loc2_.concat(getr(_loc1_.configVo));
            }
         }
         var _loc7_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc2_.length)
         {
            _loc6_ = _loc2_[_loc7_];
            _loc4_.Add(_loc6_);
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc4_.AddOther(_loc5_[_loc7_]);
            _loc7_++;
         }
         _loc4_.start();
      }
      
      private function getr(param1:ManConfigVO) : Array
      {
         var _loc4_:ResourceVO = null;
         var _loc2_:Array = [];
         for each(var _loc3_:SkillConfigVO in param1.skills)
         {
            if(_loc3_ && _loc3_.resourceId > 0)
            {
               _loc4_ = ResourceManager.getIns().getResourceByID(_loc3_.resourceId);
               _loc2_.push(_loc4_);
            }
         }
         return _loc2_;
      }
      
      private function getskills(param1:ManConfigVO) : Array
      {
         var _loc4_:String = null;
         var _loc2_:Array = [];
         for each(var _loc3_:SkillConfigVO in param1.skills)
         {
            if(_loc3_)
            {
               _loc4_ = AssetsURL.getAssetsUrlBySkc(_loc3_);
               _loc2_.push(_loc4_);
            }
         }
         return _loc2_;
      }
      
      override protected function getAssetUrl() : String
      {
         return _assurl;
      }
      
      override protected function onReady2() : void
      {
         manres = ManResourceManager.getIns().getResourceByURL(_assurl);
         super.onReady2();
      }
      
      override protected function inInit() : void
      {
         var _loc5_:* = undefined;
         var _loc12_:HBRigidBody = null;
         var _loc10_:ResourceVO = null;
         var _loc8_:ManResourceVO = null;
         var _loc9_:String = null;
         var _loc2_:SkillConfigVO = null;
         var _loc13_:Array = null;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         super.inInit();
         gameObject.screenRangeConfigVo = BattleModelManager.getIns().levelInfo.Config.screenStart[BattleModelManager.getIns().levelInfo.nowScreen - 1];
         gameObject.tag = "pet";
         rigidBody.allowRotation = false;
         this.rigidBody.body.isBullet = true;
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
         if(manConfig.collisionWall == false)
         {
            rigidBody.removeCollisionMask(1024);
         }
         _loc12_ = new HBRigidBody("kc",this.gameObject.Position,this.gameObject,manres,manConfig.bodyRec);
         _loc12_.addBoxCollider(0,0,1,1);
         _loc12_.allowRotation = false;
         if(this.gameObject.campId == 2)
         {
            _loc12_.collisionGroup = 1048576;
            _loc12_.addCollisionMask(CollisionGroup.SKILL_ROLE);
            _loc12_.setSensor(true,1048576,_loc12_.collisionMask);
         }
         else if(this.gameObject.campId == 1)
         {
            _loc12_.collisionGroup = 2;
            _loc12_.addCollisionMask(CollisionGroup.SKILL_MONSTER);
            _loc12_.setSensor(true,_loc12_.collisionGroup,_loc12_.collisionMask);
         }
         this.gameObject.addComponent(_loc12_);
         if(!_loc5_)
         {
         }
         var _loc1_:ManResourceVO = manres;
         if(_resvo.resourceType == 31 || _resvo.resourceType == 12 || _resvo.resourceType == 120)
         {
            _loc10_ = ModelManager.getManResVO(manConfig.id);
            if(this.uservo is PetUserVO && PetUserVO(this.uservo).sex == 2)
            {
               _loc10_ = ModelManager.getManResVO(manConfig.id,2);
            }
            if(this.uservo is PetUserVO)
            {
               _loc10_ = PetUserVO(this.uservo).getResourceVo();
            }
            _loc1_ = _loc8_ = ManResourceManager.getIns().getResourceByURL(_loc10_.getManBattleURL());
         }
         var _loc11_:Class = MonsterEntity;
         if(manConfig.classType > 0)
         {
            E20806;
            E9003;
            _loc9_ = "viewers.entitys.enemys.E" + manConfig.classType;
            _loc11_ = getDefinitionByName(_loc9_) as Class;
         }
         var _loc3_:ManEntity = new _loc11_(false,this.uservo.configVo,_loc1_,true,false,this.gameObject.campId);
         _loc3_.userVo = this.uservo;
         if(_loc3_.userVo.hasOwnProperty("buffTagetType") && !!_loc3_.userVo["buffTagetType"])
         {
            gameObject.buffTagetType = _loc3_.userVo["buffTagetType"];
         }
         _loc3_.userVo.type = "pet";
         _loc3_.userVo.campId = this.gameObject.campId;
         _loc3_.setSummon(summonSkill);
         if(manConfig.aoyiSkill > 0)
         {
            _loc3_.userVo.xpMax = CommonConfig.xpMax;
            if(_loc3_.userVo.isPetTower)
            {
               _loc3_.userVo.xpMax *= 0.9;
            }
         }
         if(manConfig.moveType == 0)
         {
            manConfig.moveType = 1;
         }
         if(manConfig.moveType == 1)
         {
            _loc3_.walkDir.y = 0;
         }
         else if(manConfig.moveType == 2)
         {
            rigidBody.gravMass = 0;
         }
         this.gameObject.moveType = manConfig.moveType;
         gameObject.addComponent(_loc3_);
         if(manConfig.viewRangePatorl.width != 0)
         {
            gameObject.addComponent(new ViewRecControl(manConfig.viewRangePatorl,BattleMapBase.ShowViewRectangle));
         }
         if(manConfig.viewRangeAtt && manConfig.viewRangeAtt.width != 0)
         {
            gameObject.addComponent(new AttackRecViewControl("attack1",manConfig.viewRangeAtt,BattleMapBase.ShowViewRectangle));
         }
         for(var _loc6_:String in manConfig.skills)
         {
            _loc2_ = manConfig.skills[_loc6_];
            gameObject.addComponent(new AttackRecViewControl(_loc6_,_loc2_.atkRange,BattleMapBase.ShowViewRectangle));
         }
         if(uservo.isPk)
         {
            _loc3_.CanAI = false;
         }
         GameFrame.battleModelManager.addEntity(gameObject,this.gameObject.campId);
         if(this.otherData)
         {
            _loc13_ = this.otherData.buffIds || [];
            _loc3_.petBadgeBuffids = _loc13_;
            _loc4_ = this.otherData.totalTimes || [];
            _loc7_ = 0;
            while(_loc7_ < _loc13_.length)
            {
               BuffManager.getIns().createBuffs(_loc13_[_loc7_],_loc3_,_loc3_,null,{"totalTime":_loc4_[_loc7_]});
               _loc7_++;
            }
            EventManager.emit("update pet");
         }
      }
   }
}

