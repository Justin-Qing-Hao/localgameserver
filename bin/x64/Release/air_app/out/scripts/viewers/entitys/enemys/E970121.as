package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.engine.model.buff.BuffVO;
   import com.wdcgame.tile.display.TMXLayer;
   import com.wdcgame.tile.model.ImageLayerVO;
   import com.wdcgame.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import models.managers.UserModelManager;
   import prefabs.scripts.MonsterEntity;
   import viewers.container.BattleMapBase;
   
   public class E970121 extends MonsterEntity
   {
      
      private var _mc:MovieClip;
      
      public function E970121(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function ToAttack(param1:String, param2:String = null) : void
      {
         super.ToAttack(param1,param2);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc2_:BuffVO = null;
         var _loc6_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:TMXLayer = null;
         var _loc1_:MovieClip = null;
         var _loc3_:TMXLayer = null;
         if(this.CurrentState == "skill4")
         {
            _loc2_ = BuffManager.getIns().getEntityBuffByBuffConfigId(this,26001601);
            if(_loc2_)
            {
               BuffManager.getIns().removeEntityBuffByBuffId(this,[26001601]);
               this.ClearCurrentAI();
               this.ToIdle();
               this.ToAttack("attack4");
               this._mc = null;
               _loc6_ = ["前景枯萎","背景枯萎"];
               _loc5_ = 0;
               while(_loc5_ < _loc6_.length)
               {
                  _loc4_ = BattleMapBase.Ins.map.GetLayerByName(_loc6_[_loc5_]);
                  if(_loc4_)
                  {
                     _loc1_ = ImageLayerVO(_loc4_.layerVo).displayObject as MovieClip;
                     if(_loc1_)
                     {
                        _loc1_.gotoAndPlay(1);
                        _loc4_.visible = true;
                        if(!this._mc)
                        {
                           this._mc = _loc1_;
                        }
                     }
                  }
                  _loc5_++;
               }
               _loc3_ = BattleMapBase.Ins.map.GetLayerByName("前景");
               if(_loc3_)
               {
                  _loc3_.visible = false;
               }
               return;
            }
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:BuffVO = null;
         var _loc2_:GameObject = null;
         var _loc6_:BuffVO = null;
         var _loc7_:int = 0;
         var _loc5_:CharEntity = null;
         super.doInAdvance(param1);
         if(this.CurrentState == "skill4")
         {
            _loc4_ = BuffManager.getIns().getEntityBuffByBuffConfigId(this,26001601);
            if(!_loc4_)
            {
               this.ClearCurrentAI();
               this.ToIdle();
               this.ToAttack("attack2");
               return;
            }
         }
         if(this._mc)
         {
            this.mcOnEnterFrame();
         }
         var _loc3_:Vector.<GameObject> = GameFrame.battleModelManager.getCamp1();
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc7_];
            if(_loc2_.tags.indexOf("man") > -1)
            {
               _loc6_ = BuffManager.getIns().getEntityBuffByBuffConfigId(_loc2_.getComponent(CharEntity) as CharEntity,99002301);
               if(_loc6_ && _loc6_.childrens && _loc6_.childrens.length >= 4)
               {
                  _loc5_ = _loc2_.getComponent(CharEntity) as CharEntity;
                  removeBuff(_loc2_);
                  BuffManager.getIns().createBuffs(5022601,this,_loc5_);
                  checkDamageOtherPlayer(_loc2_.Position.clone(),_loc2_);
               }
            }
            _loc7_++;
         }
      }
      
      private function removeBuff(param1:GameObject) : void
      {
         BuffManager.getIns().removeEntityBuffByBuffId(param1.getComponent(CharEntity) as CharEntity,[99002301]);
      }
      
      private function checkDamageOtherPlayer(param1:Vector2D, param2:*) : void
      {
         var _loc4_:GameObject = null;
         var _loc7_:int = 0;
         var _loc6_:Rectangle = null;
         var _loc5_:CharEntity = null;
         var _loc3_:Rectangle = new Rectangle(-190,-500,380,1000);
         _loc7_ = 0;
         while(_loc7_ < GameFrame.battleModelManager.getCamp1().length)
         {
            _loc4_ = GameFrame.battleModelManager.getCamp1()[_loc7_];
            if(_loc4_ != param2 && _loc4_.tags.indexOf("man") > -1)
            {
               _loc6_ = new Rectangle(param1.x + _loc3_.x,param1.y + _loc3_.y,_loc3_.width,_loc3_.height);
               if(_loc6_.contains(_loc4_.Position.x,_loc4_.Position.y))
               {
                  _loc5_ = _loc4_.getComponent(CharEntity) as CharEntity;
                  if(_loc5_ && _loc5_.isWudi() == false)
                  {
                     if(UserModelManager.getIns().isRole(_loc5_.manConfig.id) != false)
                     {
                        if(!(_loc5_.manConfig.id == 2032 || _loc5_.manConfig.id == 2042 || _loc5_.manConfig.id == 2043 || _loc5_.manConfig.id == 2052 || _loc5_.manConfig.id == 2033 || _loc5_.manConfig.id == 2053))
                        {
                           BuffManager.getIns().createBuffs(99002301,this.gameObject,_loc5_);
                           BuffManager.getIns().createBuffs(99002301,this.gameObject,_loc5_);
                        }
                     }
                  }
               }
            }
            _loc7_++;
         }
      }
      
      protected function mcOnEnterFrame() : void
      {
         var _loc2_:TMXLayer = null;
         var _loc1_:TMXLayer = null;
         if(this._mc.currentFrame >= this._mc.totalFrames)
         {
            _loc2_ = BattleMapBase.Ins.map.GetLayerByName("前景枯萎");
            if(_loc2_)
            {
               _loc2_.visible = false;
               this._mc.stop();
            }
            _loc2_ = BattleMapBase.Ins.map.GetLayerByName("背景枯萎");
            if(_loc2_)
            {
               _loc2_.visible = false;
            }
            _loc1_ = BattleMapBase.Ins.map.GetLayerByName("前景");
            if(_loc1_)
            {
               _loc1_.visible = true;
            }
            this._mc = null;
         }
      }
   }
}

