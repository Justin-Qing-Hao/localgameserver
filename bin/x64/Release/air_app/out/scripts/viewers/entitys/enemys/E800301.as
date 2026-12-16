package viewers.entitys.enemys
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E800301 extends MonsterEntity
   {
      
      private var _childs:Vector.<GameObject> = new Vector.<GameObject>();
      
      public function E800301(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function addSkillEntity(param1:SkillParam, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number) : void
      {
         if(param1.shootAssetLink == "skill4_2")
         {
            summon(param2,param3);
         }
         else
         {
            super.addSkillEntity(param1,param2,param3,param4,param5);
         }
      }
      
      private function summon(param1:Vector2D, param2:Vector2D) : void
      {
         var _loc3_:GameObject = null;
         var _loc6_:int = 0;
         if(isDie)
         {
            return;
         }
         _loc6_ = _childs.length - 1;
         while(_loc6_ >= 0)
         {
            _loc3_ = _childs[_loc6_];
            if(_loc3_.isDie)
            {
               _childs.splice(_loc6_,1);
            }
            _loc6_--;
         }
         var _loc5_:SkillParam = new SkillParam();
         _loc5_.x = _loc5_.y = 0;
         _loc5_.type = 9;
         _loc5_.arrowNum = 1;
         _loc5_.shootFrame = 0;
         var _loc4_:int = int(getSkillByAc("skill4").custom.mid);
         _loc5_.summonMonster = _loc4_;
         _loc5_.summonCoord = new Rectangle(param1.x,param1.y - 0,0,0);
         _loc5_.summonCoordType = 4;
         _loc5_.summonDeadWay_Idle = 20;
         addSkillEntity(_loc5_,param1,param2,null,0);
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc2_:GameObject = null;
         var _loc3_:ManEntity = null;
         super.OnSummon(param1);
         _childs.push(param1);
         if(_childs.length > 3)
         {
            _loc2_ = _childs.shift();
            _loc3_ = _loc2_.getComponent(ManEntity) as ManEntity;
            if(_loc3_)
            {
               _loc3_.GoToDie();
            }
         }
      }
   }
}

