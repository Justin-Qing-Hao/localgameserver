package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillConfigVO;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.Vector2D;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import models.managers.CommandModelManager;
   import prefabs.scripts.MonsterEntity;
   
   public class E232801 extends MonsterEntity
   {
      
      private var monsterSpeed:Number;
      
      private var targetOffset:Object;
      
      private var addHpMids:Array;
      
      private var addHpRatio:Number;
      
      private var _sons:Array;
      
      private var addHpDistance:int;
      
      private var ui_skill5:MovieClip;
      
      private var _addHpTotal:int;
      
      private var addHpMonsterToal:int;
      
      private var isSkill5:Boolean;
      
      private var uiOffset:Object;
      
      private var uiGameobject:GameObject;
      
      private var _screen:Rectangle;
      
      public function E232801(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         var _loc1_:Class = null;
         super.Awake();
         var _loc4_:SkillConfigVO = this.getSkillByAc("skill5");
         if(!_loc4_.custom)
         {
            _loc4_.custom = {};
         }
         if(_loc4_.custom)
         {
            targetOffset = _loc4_.custom.targetOffset || {
               "x":0,
               "y":0
            };
            addHpMids = _loc4_.custom.addHpMids || [];
            addHpRatio = _loc4_.custom.addHpRatio || 1;
            addHpMonsterToal = _loc4_.custom.addHpMonsterToal || 3;
            addHpDistance = _loc4_.custom.addHpDistance || 111;
            uiOffset = _loc4_.custom.uiOffset || {
               "x":0,
               "y":0
            };
         }
         _sons = [];
         var _loc2_:String = GameFrame.battleModelManager.levelInfo.Config.mapURL;
         _loc2_ = AssetsURL.getMapURL(_loc2_) + ".swf";
         var _loc3_:AssetItem = AssetManager.getIns().getAsset(_loc2_);
         try
         {
            _loc1_ = _loc3_.getClass("ui_skill5") as Class;
            this.ui_skill5 = new _loc1_();
         }
         catch(error:Error)
         {
         }
         uiGameobject = new GameObject();
         this.uiGameobject.zSort = this.gameObject.zSort + 10;
         GameFrame.scene.addChild(uiGameobject);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:Number = NaN;
         var _loc6_:int = 0;
         var _loc3_:CharEntity = null;
         var _loc2_:Vector2D = null;
         var _loc5_:int = 0;
         super.doInAdvance(param1);
         if(CurrentState == "skill5")
         {
            if(!this.isSkill5)
            {
               this.isSkill5 = true;
               if(this.ui_skill5 && !this.ui_skill5.parent)
               {
                  this.uiGameobject.addChild(this.ui_skill5);
                  this.ui_skill5.x = this.uiOffset.x;
                  this.ui_skill5.y = this.uiOffset.y;
                  this.ui_skill5.mcMask.scaleX = 0;
               }
               _addHpTotal = 0;
            }
            this.uiGameobject.setPositionXY(this.GetPosition().x,this.GetPosition().y);
         }
         else if(CurrentState != "skill5" && this.isSkill5)
         {
            this.isSkill5 = false;
            if(this.uiGameobject && this.uiGameobject.parent)
            {
               this.uiGameobject.removeChild(this.ui_skill5);
            }
            _loc4_ = this.addHpRatio * (this._addHpTotal / addHpMonsterToal);
            if(_loc4_ > 0)
            {
               this.userVo.updateHP(_loc4_,false,"");
               CommandModelManager.showAddHpNumber(this,_loc4_,this.userVo.configVo.bleedOffset);
            }
            _addHpTotal = 0;
         }
         _loc6_ = 0;
         while(_loc6_ < _sons.length)
         {
            if(_sons[_loc6_])
            {
               _loc3_ = _sons[_loc6_][0];
               if(_loc3_.isDie || _loc3_.deleted)
               {
                  _sons[_loc6_] = null;
               }
               else
               {
                  _loc2_ = _sons[_loc6_][1];
                  _loc3_.ClearOtherVelocity();
                  _loc3_.AddOtherVelocity(_loc2_);
                  _loc5_ = this.gameObject.Position.dist(_loc3_.gameObject.Position);
                  if(_loc5_ < this.addHpDistance)
                  {
                     _loc3_.userVo.updateHP(-_loc3_.userVo.allhpMax,false,"deadentity");
                     if(this.addHpMids.indexOf(_loc3_.userVo.configVo.id) > -1)
                     {
                        _addHpTotal = _addHpTotal + 1;
                        if(this.ui_skill5)
                        {
                           this.ui_skill5.mcMask.scaleX = this._addHpTotal / this.addHpMonsterToal;
                        }
                     }
                     _sons[_loc6_] = null;
                  }
               }
            }
            _loc6_++;
         }
      }
      
      override protected function doIn1Second() : void
      {
         super.doIn1Second();
         this.checkOut(this.GetIsInAttackIng() == false);
      }
      
      private function checkOut(param1:Boolean) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         if(!this.isDie && param1)
         {
            if(this.gameObject.screenRangeConfigVo)
            {
               _loc3_ = this.GetPosition().x;
               _loc2_ = this.GetPosition().y;
               if(!_screen)
               {
                  _screen = new Rectangle();
                  _screen.x = this.gameObject.screenRangeConfigVo.x;
                  _screen.y = this.gameObject.screenRangeConfigVo.y;
                  _screen.width = this.gameObject.screenRangeConfigVo.width;
                  _screen.height = this.gameObject.screenRangeConfigVo.height;
               }
               if(_screen && _screen.contains(_loc3_,_loc2_) == false)
               {
                  _loc3_ = _screen.x + _screen.width / 2;
                  _loc2_ = _screen.y + _screen.height / 2;
                  this.gameObject.setPosition(Vector2D.weak(_loc3_,_loc2_));
               }
            }
         }
      }
      
      override protected function onAnimationPlayCompleteAfter() : void
      {
         super.onAnimationPlayCompleteAfter();
         this.checkOut(true);
      }
      
      override public function OnSummon(param1:GameObject) : void
      {
         var _loc7_:int = 0;
         _loc7_ = int(this._sons.length);
         while(_loc7_ >= 0)
         {
            if(!this._sons[_loc7_])
            {
               this._sons.splice(_loc7_,1);
            }
            _loc7_--;
         }
         super.OnSummon(param1);
         var _loc6_:Number = 0;
         var _loc5_:Number = 0;
         var _loc2_:Vector2D = this.gameObject.Position.clone();
         _loc2_.x += targetOffset.x;
         _loc2_.y += targetOffset.y;
         var _loc4_:Vector2D = _loc2_.subtract(param1.Position);
         _loc4_.normalize();
         var _loc3_:CharEntity = param1.getComponent(CharEntity) as CharEntity;
         if(_loc3_)
         {
            _loc3_.ToWalk(_loc4_);
            _loc4_.multiplyWeak(_loc3_.MaxSpeed || 300);
            this._sons.push([_loc3_,_loc4_]);
         }
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         this._sons.length = 0;
         if(this.uiGameobject)
         {
            this.uiGameobject.Destroy();
         }
         _screen = null;
      }
   }
}

