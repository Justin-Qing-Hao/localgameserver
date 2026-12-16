package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DragonBoneAnimator;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.utils.SimpleTextLog;
   import dragonBones.Bone;
   import prefabs.scripts.MonsterEntity;
   
   public class E970161 extends MonsterEntity
   {
      
      private var bossAni:DragonBoneAnimator;
      
      private var dmgRate:Number = 0;
      
      private var hideBones:Array = [];
      
      public function E970161(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         bossAni = this._animator as DragonBoneAnimator;
         var _loc2_:Bone = bossAni.armature.getBone("dun1");
         var _loc1_:Bone = bossAni.armature.getBone("dun2");
         if(_loc2_ && _loc1_)
         {
            _loc2_.visible = _loc1_.visible = false;
            this.hideBones.push(_loc2_);
            this.hideBones.push(_loc1_);
         }
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc7_:Bone = null;
         var _loc3_:Bone = null;
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:GameObject = null;
         super.ToAttack(param1,param2);
         if(param1 == "skill5")
         {
            _loc7_ = bossAni.armature.getBone("dun1");
            _loc3_ = bossAni.armature.getBone("dun2");
            if(_loc7_ && _loc3_)
            {
               _loc7_.visible = _loc3_.visible = true;
               this.hideBones.length = 0;
            }
            this.updateDagRate(0);
            _loc6_ = ["下雨触发器"];
            _loc5_ = 0;
            while(_loc5_ < _loc6_.length)
            {
               _loc4_ = GameObject.FindGameObjectByName(_loc6_[_loc5_]);
               if(_loc4_)
               {
                  _loc4_.TriggerIn(this.gameObject);
               }
               _loc5_++;
            }
         }
      }
      
      override public function isWudi() : Boolean
      {
         var _loc2_:Bone = null;
         var _loc1_:Bone = null;
         if(bossAni)
         {
            _loc2_ = bossAni.armature.getBone("dun1");
            _loc1_ = bossAni.armature.getBone("dun2");
            if(_loc2_ && _loc1_ && _loc2_.visible && _loc1_.visible)
            {
               return true;
            }
         }
         return super.isWudi();
      }
      
      public function updateDagRate(param1:int) : void
      {
         var _loc2_:int = 0;
         SimpleTextLog.getIns().log2("dmgrate111====",this.userVo.getBuffProperty("dmgRate"));
         this.userVo.updatePropertyByBuff(-this.dmgRate,"dmgRate");
         var _loc4_:Bone = bossAni.armature.getBone("dun1");
         var _loc3_:Bone = bossAni.armature.getBone("dun2");
         if(_loc4_ && _loc3_)
         {
            _loc2_ = 0;
            if(this.hideBones.indexOf(_loc4_) > -1)
            {
               _loc2_++;
            }
            if(this.hideBones.indexOf(_loc3_) > -1)
            {
               _loc2_++;
            }
            this.dmgRate = 0;
            if(_loc2_ == 1)
            {
               this.dmgRate = param1;
            }
            this.userVo.updatePropertyByBuff(this.dmgRate,"dmgRate");
            SimpleTextLog.getIns().log2("dmgrate222====",this.userVo.getBuffProperty("dmgRate"));
         }
      }
      
      public function visibleFalseBone(param1:Bone) : void
      {
         this.hideBones.push(param1);
      }
   }
}

