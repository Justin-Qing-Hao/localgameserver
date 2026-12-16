package prefabs
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.error.NullError;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.engine.nape.utils.CollisionGroup;
   import com.wdcgame.engine.phys.HBRigidBody;
   import com.wdcgame.engine.res.ManResBundle;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import dragonBones.factories.BaseFactory;
   import dragonBones.objects.AnimationData;
   import flash.geom.Rectangle;
   import flash.utils.getDefinitionByName;
   import models.managers.ModelManager;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import prefabs.controls.ManFrameControl;
   import prefabs.scripts.HorseEntity;
   import prefabs.scripts.ManEntity;
   
   public class Horse extends PrefabBasic
   {
      
      private var uservo:UserVO;
      
      private var summonSkill:SkillParam;
      
      private var _manDispTexture:Object;
      
      private var _assurl:String;
      
      private var otherData:Object;
      
      public function Horse(param1:ObjectVO, param2:UserVO, param3:SkillParam, param4:Object, param5:Boolean = true)
      {
         this.otherData = param4;
         this.summonSkill = param3;
         param1.properties["aiId"] = 0;
         this.uservo = param2;
         this._manDispTexture = param4.manDispTexture;
         super(param1);
         this.gameObject.SetUserVo(this.uservo);
      }
      
      override protected function hasAssetReady() : Boolean
      {
         return false;
      }
      
      override protected function loadAsset() : void
      {
         var _loc2_:int = 0;
         var _loc3_:ManResBundle = new ManResBundle(onReady2,null,null);
         var _loc1_:Array = [];
         _loc2_ = this.uservo.configVo.resourceId;
         if(PetUserVO(this.uservo).sex == 2)
         {
            _loc2_ = int(PetConfigVO(this.uservo.configVo).resource_female);
         }
         var _loc5_:ResourceVO = PetUserVO(this.uservo).getResourceVo();
         _assurl = _loc5_.getManNormalURL();
         _resvo = _loc5_;
         var _loc4_:AssetItem = AssetManager.getIns().getAsset(getAssetUrl());
         if(_loc4_)
         {
            this.onloadAssetComplete(_loc4_);
         }
         else
         {
            AssetManager.getIns().loadAsset(getAssetUrl(),"bytes",onloadAssetComplete);
         }
      }
      
      override protected function getAssetUrl() : String
      {
         return _assurl;
      }
      
      override protected function onReady1(param1:ManResourceVO) : void
      {
         var _loc2_:AssetItem = null;
         if(gameObject.deleted == false)
         {
            if(_resvo.battle && _resvo.battle != "")
            {
               _loc2_ = AssetManager.getIns().getAsset(_resvo.getManBattleURL());
               if(_loc2_)
               {
                  this.onloadAssetComplete2(_loc2_);
               }
               else
               {
                  AssetManager.getIns().loadAsset(_resvo.getManBattleURL(),"bytes",onloadAssetComplete2);
               }
            }
            else
            {
               onReady2();
            }
         }
      }
      
      override protected function onReady2() : void
      {
         manres = ManResourceManager.getIns().getResourceByURL(_assurl);
         super.onReady2();
      }
      
      override protected function inInit() : void
      {
         var _loc5_:* = undefined;
         var _loc19_:HBRigidBody = null;
         var _loc11_:ResourceVO = null;
         var _loc13_:ManResourceVO = null;
         var _loc15_:String = null;
         var _loc9_:DragonBoneAnimator = null;
         var _loc6_:Vector.<AnimationData> = undefined;
         var _loc7_:int = 0;
         var _loc20_:Array = null;
         var _loc3_:Array = null;
         var _loc12_:int = 0;
         var _loc14_:BaseFactory = null;
         var _loc4_:Armature = null;
         var _loc10_:Boolean = false;
         var _loc8_:int = 0;
         super.inInit();
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         this.rigidBody.addCircleCollider(20,0,-20);
         this.rigidBody.addBoxCollider(0,-50,40,70);
         this.rigidBody.addCollisionMask(16384);
         this.rigidBody.addCollisionMask(1024);
         this.rigidBody.addCollisionMask(CollisionGroup.SKILL_MONSTER);
         this.rigidBody.addCollisionMask(4096);
         gameObject.tag = "horse";
         gameObject.addTags("player");
         gameObject.addTags("pet");
         gameObject.addTags("man");
         if(this.uservo.ps == 1)
         {
            gameObject.addTags("player1");
         }
         else if(this.uservo.ps == 2)
         {
            gameObject.addTags("player2");
         }
         rigidBody.allowRotation = false;
         if(manConfig.bodySize <= 0)
         {
            manConfig.bodySize = 20;
         }
         if(manConfig.bodyRec == null)
         {
            manConfig.bodyRec = new Rectangle(0,-60,40,60);
         }
         rigidBody.addCircleCollider(manConfig.bodySize,0,-manConfig.bodySize);
         rigidBody.addCollisionMask(256);
         rigidBody.addCollisionMask(65536);
         rigidBody.addCollisionMask(512);
         rigidBody.addCollisionMask(1024);
         if(manConfig.collisionWall == false)
         {
            rigidBody.removeCollisionMask(1024);
         }
         _loc19_ = new HBRigidBody("kc",this.gameObject.Position,this.gameObject,manres,manConfig.bodyRec);
         _loc19_.addBoxCollider(0,0,1,1);
         _loc19_.allowRotation = false;
         if(this.gameObject.campId == 2)
         {
            _loc19_.collisionGroup = 1048576;
            _loc19_.addCollisionMask(CollisionGroup.SKILL_ROLE);
            _loc19_.setSensor(true,1048576,CollisionGroup.SKILL_ROLE);
         }
         else if(this.gameObject.campId == 1)
         {
            _loc19_.collisionGroup = 2;
            _loc19_.addCollisionMask(CollisionGroup.SKILL_MONSTER);
            _loc19_.setSensor(true,_loc19_.collisionGroup,_loc19_.collisionMask);
         }
         this.gameObject.addComponent(_loc19_);
         this.gameObject.addComponent(new ManFrameControl("horse"));
         var _loc1_:ManResourceVO = manres;
         if(_resvo.resourceType == 31)
         {
            _loc11_ = ModelManager.getManResVO(manConfig.id);
            _loc11_ = PetUserVO(this.uservo).getResourceVo();
            _loc1_ = _loc13_ = ManResourceManager.getIns().getResourceByURL(_loc11_.getManBattleURL());
         }
         var _loc17_:Class = HorseEntity;
         if(manConfig.classType > 0)
         {
            _loc15_ = "viewers.entitys.enemys.E" + manConfig.classType;
            _loc17_ = getDefinitionByName(_loc15_) as Class;
         }
         var _loc2_:ManEntity = new _loc17_(true,manConfig,_loc1_,true,true,this.gameObject.campId);
         _loc2_.userVo = this.uservo;
         _loc2_.jumpForce = this.manConfig.jumpSpeed1;
         _loc2_.userVo.type = "horse";
         _loc2_.userVo.campId = this.gameObject.campId;
         _loc2_.setSummon(summonSkill);
         if(manConfig.moveType == 0)
         {
            manConfig.moveType = 1;
         }
         if(manConfig.moveType == 1)
         {
            _loc2_.walkDir.y = 0;
         }
         else if(manConfig.moveType == 2)
         {
            rigidBody.gravMass = 0;
         }
         this.gameObject.moveType = manConfig.moveType;
         gameObject.addComponent(_loc2_);
         var _loc16_:Bone = DragonBoneAnimator(ani).armature.getBone("图层 29");
         if(!_loc16_)
         {
            SimpleTextLog.getIns().log2("放人物的图层找不到,图层名为：图层 29");
         }
         if(_loc16_)
         {
            if(this._manDispTexture is DragonBoneAnimator)
            {
               _loc9_ = this._manDispTexture as DragonBoneAnimator;
               _loc9_.armature.animation.lastAnimationState.setPlayTimes(0);
               _loc6_ = new Vector.<AnimationData>();
               _loc7_ = _loc9_.armature.animation.animationDataList.length - 1;
               while(_loc7_ >= 0)
               {
                  if(_loc9_.armature.animation.animationDataList[_loc7_].name == "ride")
                  {
                     _loc6_.push(_loc9_.armature.animation.animationDataList[_loc7_]);
                  }
                  _loc7_--;
               }
               _loc9_.armature.animation.animationDataList = _loc6_;
               _loc16_.slot.childArmature = _loc9_.armature;
            }
         }
         GameFrame.battleModelManager.addEntity(gameObject,this.gameObject.campId);
         if(this.otherData)
         {
            _loc20_ = this.otherData.buffIds || [];
            _loc2_.petBadgeBuffids = _loc20_;
            _loc3_ = this.otherData.totalTimes || [];
            _loc12_ = 0;
            while(_loc12_ < _loc20_.length)
            {
               BuffManager.getIns().createBuffs(_loc20_[_loc12_],_loc2_,_loc2_,null,{"totalTime":_loc3_[_loc12_]});
               _loc12_++;
            }
            EventManager.emit("update pet");
         }
         var _loc18_:Boolean = PetConfigVO(this.manConfig).hetiId > 0;
         if(_loc18_)
         {
            _loc14_ = ManResourceManager.getIns().getResourceByURL(getAssetUrl()).dragonFactory;
            _loc4_ = _loc14_.buildArmature("res");
            _loc10_ = false;
            _loc8_ = 0;
            while(_loc8_ < _loc4_.armatureData.animationDataList.length)
            {
               if(_loc4_.armatureData.animationDataList[_loc8_].name == "appear_1")
               {
                  _loc10_ = true;
                  break;
               }
               _loc8_++;
            }
            if(!_loc10_)
            {
               throw new NullError("找不到 appear_1");
            }
            _loc4_.animation.gotoAndPlay("appear_1");
            _loc2_.addArmature(_loc4_);
         }
      }
   }
}

