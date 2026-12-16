package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import dragonBones.Armature;
   import flash.display.DisplayObject;
   import prefabs.scripts.MonsterEntity;
   
   public class E1710121 extends MonsterEntity
   {
      
      private var _followGa:GameObject;
      
      private var _followIsFriend:Boolean;
      
      private var skill3_2:Armature;
      
      private var skill3_2_1:Armature;
      
      public function E1710121(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         skill3_2 = this.manRes.dragonFactory.buildArmature("skill3_2");
         skill3_2.animation.gotoAndPlay("skill3_2");
         skill3_2_1 = this.manRes.dragonFactory.buildArmature("skill3_2_1");
         skill3_2_1.display.visible = false;
      }
      
      override public function OnDestroy() : void
      {
         if(skill3_2.display.parent && skill3_2.display.parent.contains(skill3_2.display))
         {
            skill3_2.display.parent.removeChild(skill3_2.display);
         }
         skill3_2.dispose();
         if(skill3_2_1.display.parent && skill3_2_1.display.parent.contains(skill3_2_1.display))
         {
            skill3_2_1.display.parent.removeChild(skill3_2_1.display);
         }
         skill3_2_1.dispose();
         skill3_2 = null;
         skill3_2_1 = null;
         super.OnDestroy();
      }
      
      override public function GoToDie() : void
      {
         skill3_2_1.animation.gotoAndPlay("skill3_2_1");
         skill3_2.display.visible = false;
         skill3_2_1.display.visible = true;
         super.GoToDie();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         super.doInAdvance(param1);
         if(_followGa)
         {
            if(_followGa.isDie)
            {
               this.userVo.SetHp(0);
            }
            else if(this.body && this.body.body)
            {
               this.gameObject.setPosition(_followGa.Position.clone());
            }
         }
         if(skill3_2_1)
         {
            skill3_2_1.advanceTime(param1);
         }
         if(skill3_2)
         {
            skill3_2.advanceTime(param1);
         }
      }
      
      override public function SetHuDunToTarget(param1:GameObject, param2:Boolean) : void
      {
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc5_:Array = null;
         var _loc4_:CharEntity = param1.getComponent(CharEntity) as CharEntity;
         _loc4_.SetHuDunMonster(this.gameObject);
         _followGa = param1;
         _followIsFriend = !param2;
         if(_followIsFriend)
         {
            _loc3_ = this.userVo.configVo.custom.buff2s;
            _loc6_ = 0;
            while(_loc6_ < _loc3_.length)
            {
               BuffManager.getIns().createBuffs(_loc3_[_loc6_],this,_loc4_);
               _loc6_++;
            }
         }
         else if(_followIsFriend)
         {
            _loc5_ = this.userVo.configVo.custom.buff1s;
            _loc6_ = 0;
            while(_loc6_ < _loc5_.length)
            {
               BuffManager.getIns().createBuffs(_loc5_[_loc6_],this,this);
               _loc6_++;
            }
         }
         _followGa.gameObject.addChild(skill3_2_1.display as DisplayObject);
         _followGa.gameObject.addChildAt(skill3_2.display as DisplayObject,0);
      }
      
      override public function GetCanNotAddBuff() : Boolean
      {
         return true;
      }
   }
}

