package viewers.entitys.petelf
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ManResourceManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.proxy.SkillProxy;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import dragonBones.Armature;
   import dragonBones.factories.BaseFactory;
   import prefabs.scripts.PetelfEntity;
   
   public class P240040101 extends PetelfEntity
   {
      
      private var targets:Vector.<GameObject>;
      
      private var ind:int;
      
      private var lines:Array = [];
      
      private var armature1_2:Vector.<DragonBoneAnimator> = new Vector.<DragonBoneAnimator>();
      
      private var stepIndex:int;
      
      public function P240040101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
      }
      
      override protected function canFollow() : Boolean
      {
         if(GetIsInAttackIng())
         {
            return false;
         }
         return super.canFollow();
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var i:int;
         var skcarr:Vector.<SkillParam>;
         var skp:SkillParam;
         var ac:String = param1;
         var animationName:String = param2;
         var ens:Vector.<GameObject> = GameFrame.battleModelManager.getManNoMeCamp(this.userVo.campId,hasNoHideEffect());
         ens.sort(function(param1:GameObject, param2:GameObject):int
         {
            if(param1.Position.x < param2.Position.x)
            {
               return -1;
            }
            if(param1.Position.x > param2.Position.x)
            {
               return 1;
            }
            return 0;
         });
         SimpleTextLog.getIns().log2("ens.length==============" + ens.length);
         if(ens.length > 20)
         {
            ens.length = 20;
         }
         this.targets = ens;
         this.lines.length = 0;
         super.ToAttack(ac,animationName);
         i = 1;
         while(i < ens.length)
         {
            skcarr = SkillProxy.BuildSKillParam(this.getSkillByAc(ac));
            skp = skcarr[0];
            this.releaseSkillParam(skp,ens[i].Position.clone(),this.GetDirection());
            i = i + 1;
         }
         ind = 0;
         stepIndex = 0;
      }
      
      override public function OnCreateSkill(param1:GameObject, param2:RigidBody, param3:SkillParam) : void
      {
         var _loc4_:DragonBoneAnimator = null;
         var _loc6_:GameObject = null;
         var _loc7_:Vector2D = null;
         var _loc5_:Vector2D = null;
         super.OnCreateSkill(param1,param2,param3);
         if(param3.shootAssetLink == "skill1_1")
         {
            _loc4_ = getarmature1_2();
            _loc4_.Play("skill1_2");
            _loc6_ = new GameObject();
            _loc6_.addComponent(_loc4_);
            _loc6_.start();
            _loc6_.zSort = this.gameObject.zSort - 1;
            _loc6_.Awake();
            _loc6_.data = {
               "endPos":param1.Position.clone(),
               "skp":param3,
               "display":_loc4_.Display
            };
            GameFrame.scene.addChild(_loc6_);
            this.lines.push(_loc6_);
            _loc7_ = new Vector2D(this.gameObject.Position.x,this.gameObject.Position.y - 30);
            _loc6_.setPosition(_loc7_);
            _loc5_ = param1.Position.subtract(_loc6_.Position);
            _loc4_.Display.scaleX = _loc5_.length / 400;
            _loc6_.rotation = _loc5_.angle2;
         }
      }
      
      private function getarmature1_2() : DragonBoneAnimator
      {
         var _loc4_:String = null;
         var _loc1_:BaseFactory = null;
         var _loc2_:Armature = null;
         var _loc3_:DragonBoneAnimator = null;
         if(this.armature1_2.length <= 0)
         {
            _loc4_ = ResourceManager.getIns().getResourceByID(manConfig.resourceId).getManNormalURL();
            _loc1_ = ManResourceManager.getIns().getResourceByURL(_loc4_).dragonFactory;
            _loc2_ = _loc1_.buildArmature("skill1_2");
            _loc3_ = new DragonBoneAnimator();
            DragonBoneAnimator(_loc3_).addArmature(_loc2_);
            this.armature1_2.push(_loc3_);
         }
         return armature1_2.shift();
      }
      
      override public function releaseSkillParam(param1:SkillParam, param2:Vector2D, param3:Vector2D) : void
      {
         if(targets.length < 1)
         {
            return;
         }
         if(ind == 0)
         {
         }
         param2 = this.targets[ind].Position.clone();
         ind = ind + 1;
         super.releaseSkillParam(param1,param2,param3);
      }
      
      override public function OnSkillControlBaseDestroy(param1:SkillParam, param2:GameObject) : void
      {
         super.OnSkillControlBaseDestroy(param1,param2);
         if(param1.shootAssetLink == "skill1_1")
         {
            clearLines(param1);
         }
      }
      
      private function clearLines(param1:SkillParam) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         _loc3_ = 0;
         while(_loc3_ < lines.length)
         {
            _loc2_ = GameObject(lines[_loc3_]).data;
            if(_loc2_ && _loc2_.skp == param1)
            {
               this.armature1_2.push(GameObject(lines[_loc3_]).getComponent(DragonBoneAnimator));
               GameObject(lines[_loc3_]).RemoveComponentClass(DragonBoneAnimator);
               GameObject(lines[_loc3_]).FlagDelete();
               lines[_loc3_] = null;
               lines.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      override public function OnDestroy() : void
      {
         var _loc3_:int = 0;
         var _loc2_:DragonBoneAnimator = null;
         var _loc1_:GameObject = null;
         super.OnDestroy();
         _loc3_ = 0;
         while(_loc3_ < this.armature1_2.length)
         {
            _loc3_++;
         }
         while(this.armature1_2.length > 0)
         {
            _loc2_ = this.armature1_2.shift();
            _loc2_.armature.dispose();
            _loc2_.Destroy();
         }
         while(this.lines.length > 0)
         {
            _loc1_ = this.lines.shift();
            _loc1_.Destroy();
         }
         armature1_2 = null;
         this.targets = null;
         this.lines = null;
      }
   }
}

