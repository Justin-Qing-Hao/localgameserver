package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   
   public class E800101 extends MonsterEntity
   {
      
      private var _childs:Vector.<GameObject> = new Vector.<GameObject>();
      
      public function E800101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function addSkillEntity(param1:SkillParam, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number) : void
      {
         super.addSkillEntity(param1,param2,param3,param4,param5);
         if(param1.shootAssetLink == "skill3_1")
         {
            startSummon(param2.clone());
         }
      }
      
      private function startSummon(param1:Vector2D) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            GameFrame.juggler.delayCall(summon,(_loc2_ + 1) * 2.4,param1);
            _loc2_++;
         }
      }
      
      private function summon(param1:Vector2D) : void
      {
         var _loc2_:GameObject = null;
         var _loc6_:int = 0;
         var _loc3_:SkillParam = null;
         _loc6_ = _childs.length - 1;
         while(_loc6_ >= 0)
         {
            _loc2_ = _childs[_loc6_];
            if(_loc2_.isDie)
            {
               _childs.splice(_loc6_,1);
            }
            _loc6_--;
         }
         _loc3_ = new SkillParam();
         _loc3_.x = _loc3_.y = 0;
         _loc3_.type = 9;
         _loc3_.arrowNum = 1;
         _loc3_.shootFrame = 0;
         var _loc5_:Number = 800201;
         var _loc4_:Object = getSkillByAc("skill3").custom;
         if(_loc4_)
         {
            _loc5_ = Number(_loc4_.mid);
         }
         _loc3_.summonMonster = _loc5_;
         _loc3_.summonCoord = new Rectangle(param1.x,param1.y,0,0);
         _loc3_.summonCoordType = 2;
         _loc3_.summonSurvivalTime = 10;
         addSkillEntity(_loc3_,this.GetPosition().clone(),this.GetDirection().clone(),null,0);
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc2_:GameObject = null;
         var _loc3_:ManEntity = null;
         super.OnSummon(param1);
         _childs.push(param1);
         if(_childs.length > 4)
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

