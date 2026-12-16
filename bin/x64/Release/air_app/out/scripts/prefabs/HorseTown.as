package prefabs
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.nape.utils.CBTypes;
   import com.wdcgame.prefabs.PrefabBasic;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.UnionManager;
   import dragonBones.Armature;
   import dragonBones.Bone;
   import dragonBones.factories.BaseFactory;
   import dragonBones.objects.AnimationData;
   import models.GameData;
   import models.managers.ModelManager;
   import models.vo.PetConfigVO;
   import models.vo.PetUserVO;
   import models.vo.UserVO;
   import org.moon.TextManager;
   import prefabs.controls.ManInTownControl;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.RoleTownEntity;
   
   public class HorseTown extends PrefabBasic
   {
      
      private var uservo:UserVO;
      
      private var summonSkill:SkillParam;
      
      private var _manDispTexture:Object;
      
      private var _assurl:String;
      
      private var otherData:Object;
      
      private var char:ManEntity;
      
      public function HorseTown(param1:ObjectVO, param2:UserVO, param3:SkillParam, param4:Object, param5:Boolean = true)
      {
         this.otherData = param4;
         this.summonSkill = param3;
         param1.properties["aiId"] = 0;
         this.uservo = param2;
         this._manDispTexture = param4.texture;
         super(param1);
         this.gameObject.SetUserVo(this.uservo);
         this.gameObject.Position = getPositon();
      }
      
      override protected function hasAssetReady() : Boolean
      {
         return false;
      }
      
      override protected function loadAsset() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc2_ = this.uservo.configVo.resourceId;
         if(PetUserVO(this.uservo).sex == 2)
         {
            _loc2_ = int(PetConfigVO(this.uservo.configVo).resource_female);
         }
         var _loc3_:ResourceVO = PetUserVO(this.uservo).getResourceVo();
         _assurl = _loc3_.getManNormalURL();
         _resvo = _loc3_;
         super.loadAsset();
      }
      
      override protected function getAssetUrl() : String
      {
         return _assurl;
      }
      
      override protected function onReady1(param1:ManResourceVO) : void
      {
         start();
      }
      
      override protected function inInit() : void
      {
         var _loc7_:* = undefined;
         var _loc12_:ManResourceVO = null;
         var _loc10_:DragonBoneAnimator = null;
         var _loc8_:Vector.<AnimationData> = undefined;
         var _loc9_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:Array = null;
         var _loc21_:Object = null;
         var _loc16_:String = null;
         var _loc4_:String = null;
         var _loc11_:ResourceVO = null;
         var _loc6_:int = 0;
         var _loc13_:BaseFactory = null;
         var _loc5_:Armature = null;
         super.inInit();
         this.rigidBody.addCbTypes(CBTypes.manCbType);
         this.rigidBody.addCircleCollider(16,0,-16);
         if(this.uservo.isMe)
         {
            this.rigidBody.addCollisionMask(16384);
         }
         this.rigidBody.addCollisionMask(1024);
         this.rigidBody.gravMass = 0;
         gameObject.tag = "horse";
         rigidBody.allowRotation = false;
         var _loc18_:Boolean = false;
         if(manConfig.moveType == 2)
         {
            rigidBody.addCollisionMask(1024);
            _loc18_ = true;
         }
         else
         {
            rigidBody.addCollisionMask(256);
            rigidBody.addCollisionMask(512);
         }
         if(manConfig.collisionWall == false)
         {
            rigidBody.removeCollisionMask(1024);
         }
         this.gameObject.addComponent(new ManInTownControl(this.otherData));
         var _loc1_:ManResourceVO = manres;
         if(_resvo.resourceType == 31)
         {
            _loc1_ = _loc12_ = ManResourceManager.getIns().getResourceByURL(ModelManager.getManResVO(manConfig.id).getManBattleURL());
         }
         var _loc19_:Class = RoleTownEntity;
         char = new _loc19_(true,manConfig,_loc1_,true,true,this.gameObject.campId);
         char.userVo = this.uservo;
         char.jumpForce = this.manConfig.jumpSpeed1;
         char.userVo.type = "horse";
         char.userVo.campId = this.gameObject.campId;
         char.setSummon(summonSkill);
         this.gameObject.moveType = 2;
         gameObject.addComponent(char);
         var _loc17_:Bone = DragonBoneAnimator(ani).armature.getBone("图层 29");
         if(!_loc17_)
         {
            SimpleTextLog.getIns().log2("放人物的图层找不到,图层名为：图层 29");
         }
         if(_loc17_)
         {
            if(this._manDispTexture is DragonBoneAnimator)
            {
               _loc10_ = this._manDispTexture as DragonBoneAnimator;
               _loc10_.armature.animation.lastAnimationState.setPlayTimes(0);
               _loc8_ = new Vector.<AnimationData>();
               _loc9_ = _loc10_.armature.animation.animationDataList.length - 1;
               while(_loc9_ >= 0)
               {
                  if(_loc10_.armature.animation.animationDataList[_loc9_].name == "ride")
                  {
                     _loc8_.push(_loc10_.armature.animation.animationDataList[_loc9_]);
                  }
                  _loc9_--;
               }
               _loc10_.armature.animation.animationDataList = _loc8_;
               _loc17_.slot.childArmature = _loc10_.armature;
            }
         }
         var _loc22_:UserVO = this.uservo.playerUserVo;
         var _loc15_:* = 16776960;
         if(_loc22_.isMe == false)
         {
            _loc15_ = 16777215;
         }
         char.ShowName(_loc15_,TextManager.fonts[TextManager.fontName],-150,_loc22_.name);
         var _loc14_:int = 0;
         if(_loc22_.userId == GameData.uid && UnionManager.getIns().myUnionId != "")
         {
            _loc14_ = 1;
         }
         else if(_loc22_.unionData.name)
         {
            _loc14_ = 2;
         }
         if(_loc14_ != 0)
         {
            _loc2_ = ["盟主","副盟主","护法","精英","成员","见习成员"];
            _loc3_ = [65280,65520,65520,65520,65520,65520];
            if(_loc14_ == 1)
            {
               _loc21_ = UnionManager.getIns().unionData;
            }
            else
            {
               _loc21_ = _loc22_.unionData;
            }
            _loc16_ = _loc21_.name + "-" + _loc2_[_loc21_.job];
            _loc15_ = uint(_loc3_[_loc21_.job]);
            char.ShowUnionInfo(_loc16_,_loc15_,TextManager.fonts[TextManager.fontName],-166);
         }
         if(_loc18_ == false)
         {
            char.ShowShade();
         }
         if(_loc22_.equipments.title != null || 1)
         {
            _loc11_ = ResourceManager.getIns().getTitleResourceByUserVo(_loc22_);
            if(_loc11_)
            {
               _loc4_ = _loc11_.getIcon1Url();
               _loc6_ = -150;
               if(_loc14_)
               {
                  _loc6_ = -160;
               }
               char.showManTitle(_loc4_,-160);
            }
         }
         GameFrame.battleModelManager.addEntity(gameObject,this.gameObject.campId);
         var _loc20_:Boolean = PetConfigVO(this.manConfig).hetiId > 0;
         if(_loc20_)
         {
            _loc13_ = ManResourceManager.getIns().getResourceByURL(getAssetUrl()).dragonFactory;
            _loc5_ = _loc13_.buildArmature("res");
            _loc5_.animation.gotoAndPlay("appear_1");
            char.addArmature(_loc5_);
         }
      }
      
      override protected function endInit() : void
      {
         super.endInit();
         char.ToPlayIdle();
         if(char.userVo.isMe == false)
         {
            gameObject.visible = ModelManager.getIns().isTownCityShowOtherPlayer;
         }
      }
   }
}

