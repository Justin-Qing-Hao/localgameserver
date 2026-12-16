package viewers.entitys.enemys
{
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.AttackInfoVO;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.textures.Texture;
   import com.wdcgame.utils.Vector2D;
   import flash.display.Bitmap;
   import prefabs.scripts.MonsterEntity;
   
   public class E140601 extends MonsterEntity
   {
      
      private static const pery:Number = 0.017453292519943295;
      
      private var isCreate:Boolean;
      
      private var _sons:Array;
      
      private var ang:Number = 0;
      
      public function E140601(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         isCreate = false;
         super.ToAttack(param1,param2);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Bitmap = null;
         super.doInAdvance(param1);
         if(this.GetCurrentActionState() == "skill5" && isCreate == false)
         {
            isCreate = true;
            this.createSon();
         }
         if(this._sons)
         {
            _loc3_ = 0;
            while(_loc3_ < this._sons.length)
            {
               _loc2_ = this._sons[_loc3_];
               if(_loc2_)
               {
                  ang += 0.017453292519943295;
                  _loc2_.y += Math.cos(ang);
               }
               _loc3_++;
            }
         }
      }
      
      private function createSon() : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc1_:Texture = null;
         var _loc2_:Bitmap = null;
         var _loc4_:int = 0;
         if(!this._sons)
         {
            this._sons = [];
            _loc3_ = [[-121,-142],[-147,-116],[-147,-82]];
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc1_ = this.manRes.getTextureByName("skill5_20000");
               _loc2_ = new Bitmap(_loc1_.bd);
               this._animator.Display.addChild(_loc2_);
               _loc2_.x = _loc3_[_loc5_][0] - _loc1_.bd.width / 2;
               _loc2_.y = _loc3_[_loc5_][1] - _loc1_.bd.height / 2;
               this._sons.push(_loc2_);
               _loc5_++;
            }
         }
         _loc4_ = 0;
         while(_loc4_ < this._sons.length)
         {
            if(this._sons[_loc4_])
            {
               this._sons[_loc4_].visible = true;
            }
            _loc4_++;
         }
      }
      
      override public function onHurted(param1:EntityBase, param2:SkillParam, param3:AttackInfoVO) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Bitmap = null;
         var _loc7_:Vector2D = null;
         var _loc5_:SkillConfigVO = null;
         super.onHurted(param1,param2,param3);
         if(this._sons)
         {
            _loc6_ = 0;
            while(_loc6_ < this._sons.length)
            {
               _loc4_ = this._sons[_loc6_];
               if(_loc4_ && _loc4_.visible)
               {
                  _loc4_.visible = false;
                  _loc7_ = this.GetPosition().clone();
                  _loc7_.x = _loc7_.x + (_loc4_.x + _loc4_.width / 2) * this.GetDirection().x;
                  _loc7_.y += _loc4_.y + _loc4_.height / 2;
                  _loc5_ = this.getSkillByAc("attack2");
                  this.RelaseSkill(_loc5_,_loc7_,this.GetDirection().clone());
                  break;
               }
               _loc6_++;
            }
         }
      }
   }
}

