package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.utils.Vector2D;
   import flash.display.MovieClip;
   import models.managers.ModelManager;
   import prefabs.scripts.MonsterEntity;
   
   public class E50715 extends MonsterEntity
   {
      
      private var _hunDunMc:MovieClip;
      
      private var _monsterNames:Array = ["02_水蛇","03_水蛇","04_风蛇","05_风蛇","06_火蛇","07_火蛇","08_雷蛇","09_雷蛇"];
      
      private var _monsters:Array = [null,null,null,null,null,null,null,null];
      
      private var _damBuff:BuffVO;
      
      private var _damRate:Number;
      
      private var _currentSkill2Target:GameObject;
      
      public function E50715(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         var _loc2_:Class = ModelManager.getMapAssetClass("hudun");
         var _loc1_:MovieClip = new _loc2_();
         this.Display.addChild(_loc1_);
         _hunDunMc = _loc1_;
         BuffManager.getIns().createBuffs(19000301,this,this);
      }
      
      override public function addBuffVo(param1:BuffVO) : void
      {
         super.addBuffVo(param1);
         if(param1.type == 19 && param1.sendEntity == this)
         {
            _damBuff = param1;
            _damRate = param1.attributeV3;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override protected function doIn1Second() : void
      {
         var _loc1_:GameObject = null;
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc5_:int = 0;
         var _loc2_:MovieClip = null;
         super.doIn1Second();
         _loc4_ = 0;
         while(_loc4_ < _monsterNames.length)
         {
            if(!_monsters[_loc4_])
            {
               _loc3_ = "" + _monsterNames[_loc4_];
               _loc1_ = GameObject.FindGameObjectByName(_loc3_);
               if(_loc1_)
               {
                  _monsters[_loc4_] = _loc1_;
               }
            }
            _loc4_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _monsters.length)
         {
            _loc1_ = _monsters[_loc5_];
            if(_loc1_)
            {
               _loc2_ = _hunDunMc["mc_" + _loc1_.name];
               if((_loc1_.isDie || _loc1_.deleted) && _loc2_)
               {
                  if(_hunDunMc.contains(_loc2_) && _loc2_.parent)
                  {
                     _hunDunMc.removeChild(_loc2_);
                     this.userVo.updatePropertyByBuff(-_damRate / 8,"dmgRate");
                  }
               }
            }
            _loc5_++;
         }
      }
      
      override public function onGetTargetPos(param1:SkillParam, param2:GameObject, param3:Vector2D) : void
      {
         var _loc4_:GameObject = null;
         var _loc7_:GameObject = null;
         var _loc10_:int = 0;
         var _loc6_:Vector2D = null;
         var _loc5_:Vector2D = null;
         super.onGetTargetPos(param1,param2,param3);
         var _loc9_:Vector.<GameObject> = GameObject.FindGameObjectsByName("冥火墙");
         var _loc8_:Number = 9999;
         _loc10_ = 0;
         while(_loc10_ < _loc9_.length)
         {
            _loc4_ = _loc9_[_loc10_];
            _loc6_ = param2.Position.subtract(_loc4_.Position);
            if(_loc6_.length < _loc8_)
            {
               _loc8_ = _loc6_.length;
               _loc7_ = _loc4_;
            }
            _loc10_++;
         }
         if(_loc7_)
         {
            param3.setXY(_loc7_.Position.x,_loc7_.Position.y);
            _loc5_ = this.GetPosition().clone();
            _loc5_.y = _loc5_.y + param1.y;
            _loc8_ = _loc5_.subtract(param3).length;
            param1.shootTime = _loc8_ / param1.shootSpeed;
            param1.otherdata = {"tar":_loc7_};
            _currentSkill2Target = _loc7_;
         }
      }
      
      override public function OnSkillControlBaseDestroy(param1:SkillParam, param2:GameObject) : void
      {
         super.OnSkillControlBaseDestroy(param1,param2);
         if(param1.shootAssetLink == "skill2_1")
         {
            if(param1.otherdata)
            {
               if(param1.otherdata.delayCall)
               {
                  GameFrame.juggler.remove(param1.otherdata.delayCall);
               }
               param1.otherdata.tar.active = true;
               param1.otherdata.delayCall = GameFrame.juggler.delayCall(resetSkill2Target,5,param1);
            }
         }
      }
      
      private function resetSkill2Target(param1:SkillParam) : void
      {
         if(param1.otherdata)
         {
            if(param1.otherdata.delayCall)
            {
               GameFrame.juggler.remove(param1.otherdata.delayCall);
            }
            param1.otherdata.tar.active = false;
         }
      }
   }
}

