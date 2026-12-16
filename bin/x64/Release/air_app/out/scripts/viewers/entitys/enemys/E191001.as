package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.utils.Vector2D;
   import prefabs.scripts.MonsterEntity;
   
   public class E191001 extends MonsterEntity
   {
      
      private var danyaoOffset:Vector2D;
      
      private var danyao:SkillEntity;
      
      private var buffIds:Array;
      
      public function E191001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         buffIds = [];
         danyaoOffset = new Vector2D();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:GameObject = null;
         var _loc2_:CharEntity = null;
         var _loc4_:int = 0;
         super.doInAdvance(param1);
         if(danyao)
         {
            if(danyao.deleted)
            {
               danyao = null;
               _loc3_ = this.gameObject.parentGameObject;
               if(_loc3_)
               {
                  _loc2_ = _loc3_.getComponent(CharEntity) as CharEntity;
                  if(_loc2_ && _loc2_.isDie == false)
                  {
                     _loc4_ = 0;
                     while(_loc4_ < buffIds.length)
                     {
                        BuffManager.getIns().createBuffs(buffIds[_loc4_],this,_loc2_);
                        _loc4_++;
                     }
                  }
               }
            }
         }
      }
      
      override public function GoToDie() : void
      {
         var _loc2_:GameObject = null;
         var _loc1_:CharEntity = null;
         var _loc3_:Object = null;
         if(this.userVo.isDie)
         {
            buffIds = [];
            _loc2_ = this.gameObject.parentGameObject;
            if(_loc2_)
            {
               _loc1_ = _loc2_.getComponent(CharEntity) as CharEntity;
               if(_loc1_)
               {
                  _loc3_ = _loc1_.manConfig.custom;
                  if(_loc3_)
                  {
                     danyaoOffset.x = _loc3_.danyaoOffset[0];
                     danyaoOffset.y = _loc3_.danyaoOffset[1];
                     buffIds = _loc3_.buffIds || buffIds;
                  }
               }
            }
            showDead(1);
            showDanYao();
         }
         else
         {
            this.showDead(2);
         }
         super.GoToDie();
      }
      
      private function showDanYao() : void
      {
         var _loc4_:Vector2D = null;
         var _loc3_:SkillParam = new SkillParam();
         _loc3_.type = 2;
         _loc3_.shootAssetLink = "danyao";
         _loc3_.shootTime = 1;
         _loc3_.shootFrame = 0;
         _loc3_.shootSpeed = 600;
         _loc3_.skillConfig = new SkillConfigVO();
         _loc3_.x = _loc3_.y = 0;
         _loc3_.shootThrough = 1;
         _loc3_.type = 2;
         _loc3_.atkMax = 0;
         _loc3_.hasHitEffect = false;
         var _loc1_:Vector2D = new Vector2D(0,-1);
         var _loc2_:Vector2D = this.gameObject.Position.clone();
         _loc2_.y -= 70;
         if(this.gameObject.parentGameObject)
         {
            _loc4_ = this.gameObject.parentGameObject.Position.clone();
            _loc4_.x = _loc4_.x + this.gameObject.parentGameObject.DirectionX * danyaoOffset.x;
            _loc4_.y += this.gameObject.parentGameObject.DirectionY * danyaoOffset.y;
            _loc1_ = _loc4_.subtract(_loc2_);
            _loc3_.shootTime = _loc1_.length / _loc3_.shootSpeed;
            _loc1_.normalize();
         }
         this.releaseSkillParam(_loc3_,_loc2_,_loc1_);
         danyao = SkillEntity.getByParentAndEffLink(this,_loc3_.shootAssetLink);
      }
      
      private function showDead(param1:int = 1) : void
      {
         var _loc2_:SkillParam = new SkillParam();
         _loc2_.type = 2;
         _loc2_.shootAssetLink = "dead_" + param1;
         _loc2_.shootFrame = 0;
         _loc2_.skillConfig = new SkillConfigVO();
         _loc2_.x = _loc2_.y = 0;
         _loc2_.shootThrough = 1;
         _loc2_.atkMax = 0;
         _loc2_.hasHitEffect = false;
         this.releaseSkillParam(_loc2_,this.GetPosition().clone(),this.GetDirection().clone());
      }
      
      override public function UpdateHpBar() : void
      {
         super.UpdateHpBar();
         this.showHpBar();
      }
   }
}

