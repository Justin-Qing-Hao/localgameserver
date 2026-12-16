package viewers.entitys.enemys
{
   import com.wdcgame.engine.actions.man.SkillEntity;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.controls.skill.SkillControl;
   import com.wdcgame.engine.managers.SkillModelManager;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Rectangle;
   import prefabs.scripts.MonsterEntity;
   
   public class E701001 extends MonsterEntity
   {
      
      private var _sons:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var lines:Object = {};
      
      public function E701001(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc6_:int = 0;
         var _loc4_:GameObject = null;
         var _loc5_:int = 0;
         var _loc2_:SkillEntity = null;
         super.doInAdvance(param1);
         var _loc3_:Array = [];
         _loc6_ = this._sons.length - 1;
         while(_loc6_ >= 0)
         {
            _loc4_ = this._sons[_loc6_];
            if(_loc4_.isDie || _loc4_.deleted)
            {
               _loc3_.push(_loc4_.Id);
               this._sons.splice(_loc6_,1);
            }
            _loc6_--;
         }
         if(_loc3_.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc2_ = this.lines[_loc3_[_loc5_]][0];
               if(_loc2_)
               {
                  _loc2_.ga.Destroy();
               }
               delete this.lines[_loc3_[_loc5_]];
               _loc5_++;
            }
            this.startLine();
         }
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc2_:Vector2D = null;
         var _loc3_:SkillConfigVO = null;
         super.OnSummon(param1);
         this._sons.push(param1);
         if(this._sons.length > 0)
         {
            _loc2_ = this._sons[this._sons.length - 1].Position;
            _loc3_ = SkillModelManager.getIns().getSkillConfigVOByID(3105607,false);
            this.RelaseSkill(_loc3_,_loc2_,Vector2D.right);
            this.startLine();
         }
      }
      
      private function startLine() : void
      {
         var _loc3_:int = 0;
         var _loc2_:GameObject = null;
         var _loc1_:SkillEntity = null;
         _loc3_ = 0;
         while(_loc3_ < this._sons.length)
         {
            _loc2_ = this._sons[_loc3_];
            _loc1_ = this.lines[_loc2_.Id][0];
            if(this._sons.length - 1 == _loc3_)
            {
               _loc1_.ga.setPositionXY(-999,-999);
            }
            else
            {
               this.lineto(this._sons[_loc3_],this._sons[_loc3_ + 1],_loc1_);
            }
            _loc3_++;
         }
      }
      
      private function lineto(param1:GameObject, param2:GameObject, param3:SkillEntity) : void
      {
         var _loc6_:Vector2D = param1.Position;
         var _loc5_:Vector2D = param2.Position;
         var _loc7_:Vector2D = _loc5_.subtract(_loc6_);
         var _loc8_:SkillControl = param3.ga.getComponent(SkillControl) as SkillControl;
         param3.ga.setPositionXY(_loc6_.x,_loc6_.y);
         var _loc4_:RigidBody = param3.ga.getComponent(RigidBody) as RigidBody;
         var _loc9_:Rectangle = _loc4_.lastRec.clone();
         _loc9_.width = _loc7_.length;
         _loc4_.setSize(_loc9_);
         _loc4_.rotation = _loc7_.angle;
         param3.ga.Display.scaleX = _loc7_.length / 220;
      }
      
      override public function addSkillEntity(param1:SkillParam, param2:Vector2D, param3:Vector2D, param4:Vector.<String>, param5:Number) : void
      {
         super.addSkillEntity(param1,param2,param3,param4,param5);
      }
      
      override protected function onAddSkillEntity(param1:SkillEntity) : void
      {
         var _loc2_:int = 0;
         super.onAddSkillEntity(param1);
         if(param1.skillConfigVo.id == 3105607)
         {
            _loc2_ = this._sons[this._sons.length - 1].Id;
            if(!this.lines[_loc2_])
            {
               this.lines[_loc2_] = [];
            }
            this.lines[_loc2_].push(param1);
         }
      }
      
      override public function OnDestroy() : void
      {
         var _loc3_:int = 0;
         var _loc2_:GameObject = null;
         _loc3_ = this._sons.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = this._sons[_loc3_];
            _loc2_.Destroy();
            _loc3_--;
         }
         this._sons.length = 0;
         for each(var _loc1_:Array in this.lines)
         {
            _loc1_[0].ga.Destroy();
         }
         this.lines = {};
         super.OnDestroy();
      }
   }
}

