package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import flash.display.MovieClip;
   import prefabs.scripts.MonsterEntity;
   
   public class E170705 extends MonsterEntity
   {
      
      private var sword_0:MovieClip;
      
      private var sword_1:MovieClip;
      
      private var sword_mcs:Array;
      
      private var delayFrame:Object;
      
      public function E170705(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         this.sword_mcs = [[],[]];
         super.Awake();
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         var _loc10_:MovieClip = null;
         var _loc12_:MovieClip = null;
         var _loc3_:int = 0;
         var _loc9_:SkillConfigVO = null;
         var _loc8_:Number = NaN;
         var _loc5_:String = null;
         var _loc6_:Array = null;
         var _loc11_:int = 0;
         var _loc4_:String = null;
         var _loc7_:Array = null;
         super.ToAttack(param1,param2);
         if(param1 == "protect")
         {
            param1;
            this.addSword();
         }
         else
         {
            if(param1 == "skill4" || this.isInAttacking == false)
            {
               return;
            }
            if(this.sword_mcs[0].length > 0)
            {
               _loc10_ = this.sword_mcs[0].shift();
               _loc10_.visible = false;
               if(this.sword_mcs[0].length == 1)
               {
                  _loc10_ = this.sword_mcs[0].shift();
                  _loc10_.visible = false;
               }
            }
            if(this.sword_mcs[1].length > 0)
            {
               _loc12_ = this.sword_mcs[1].shift();
               _loc12_.visible = false;
               _loc3_ = 3093507;
               if(this.manConfig.custom && this.manConfig.custom.protectSkill)
               {
                  _loc3_ = int(this.manConfig.custom.protectSkill);
               }
               _loc9_ = SkillModelManager.getIns().getSkillConfigVOByID(_loc3_);
               _loc8_ = 0;
               if(!this.delayFrame)
               {
                  this.delayFrame = {};
                  if(this.manConfig.custom)
                  {
                     if(this.manConfig.custom.delayFrame)
                     {
                        _loc5_ = this.manConfig.custom.delayFrame;
                        _loc6_ = _loc5_.split(";");
                        _loc11_ = 0;
                        while(_loc11_ < _loc6_.length)
                        {
                           _loc4_ = _loc6_[_loc11_];
                           _loc7_ = _loc4_.split("_");
                           this.delayFrame[_loc7_[0]] = int(_loc7_[1]);
                           _loc11_++;
                        }
                     }
                  }
               }
               _loc8_ = Number(this.delayFrame[param1] || 10);
               _loc8_ = _loc8_ / 30;
               GameFrame.juggler.delayCall(skillSword,_loc8_,_loc9_);
            }
         }
      }
      
      private function skillSword(param1:SkillConfigVO) : void
      {
         if(this.isInAttacking)
         {
            this.RelaseSkill(param1,this.GetPosition().clone(),this.GetDirection().clone());
         }
      }
      
      private function addSword() : void
      {
         var _loc2_:String = GameFrame.battleModelManager.levelInfo.Config.mapURL;
         _loc2_ = AssetsURL.getMapURL(_loc2_) + ".swf";
         var _loc3_:AssetItem = AssetManager.getIns().getAsset(_loc2_);
         var _loc1_:Class = _loc3_.getClass("sword_0") as Class;
         if(this.sword_0 && this.sword_0.parent && this.sword_0.parent.contains(this.sword_0))
         {
            this.sword_0.parent.removeChild(this.sword_0);
            this.sword_0 = null;
         }
         if(this.sword_1 && this.sword_1.parent && this.sword_1.parent.contains(this.sword_1))
         {
            this.sword_1.parent.removeChild(this.sword_1);
            this.sword_1 = null;
         }
         this.sword_0 = new _loc1_();
         this.gameObject.addChild(this.sword_0);
         _loc1_ = _loc3_.getClass("sword_1") as Class;
         this.sword_1 = new _loc1_();
         this.gameObject.addChildAt(this.sword_1,0);
         this.sword_mcs = [[this.sword_0.sword1_0,this.sword_0.sword2_0,this.sword_0.sword3_0,this.sword_0.yuan],[this.sword_1.sword1_1,this.sword_1.sword2_1,this.sword_1.sword3_1]];
      }
   }
}

