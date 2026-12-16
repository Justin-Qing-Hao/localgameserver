package viewers.entitys.enemys
{
   import com.wdcgame.engine.animation.DelayedCall;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.MovieClipAni;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetItem;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.Vector2D;
   import flash.geom.Point;
   import models.managers.BattleModelManager;
   import models.vo.UserVO;
   import prefabs.scripts.ManEntity;
   import prefabs.scripts.MonsterEntity;
   import viewers.container.layers.BattleTopLayer;
   import viewers.container.layers.BattleTopLayerMediator;
   
   public class E500101 extends MonsterEntity
   {
      
      private var deadEffectType:int;
      
      private var deadEffectValue:int;
      
      private var _buffTimer:DelayedCall;
      
      private var _screenBuffGameObject:GameObject;
      
      public function E500101(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.body.enableGrav(false);
         body.collisionGroup = 128;
         body.addCollisionMask(256);
         body.addCollisionMask(1024);
         ToWalk(Vector2D.weak(0,1));
         SetVelocity(Vector2D.weak(0,1).multiply(MaxSpeed));
      }
      
      override public function setOther(param1:Object) : void
      {
         super.setOther(param1);
         if(!param1)
         {
            return;
         }
         deadEffectType = param1.deadEffectType;
         deadEffectValue = param1.deadEffectValue;
      }
      
      override public function GoToDie() : void
      {
         var _loc4_:UserVO = null;
         var _loc6_:BattleTopLayerMediator = null;
         var _loc1_:BattleTopLayer = null;
         var _loc5_:String = null;
         var _loc12_:AssetItem = null;
         var _loc3_:Class = null;
         var _loc7_:MovieClipAni = null;
         var _loc13_:Point = null;
         var _loc9_:int = 0;
         var _loc10_:UserVO = null;
         var _loc2_:GameObject = null;
         var _loc11_:ManEntity = null;
         super.GoToDie();
         if(this.userVo.isKillBySelf)
         {
            if(this.gameObject.childrensGameObject.length > 0)
            {
               _loc4_ = UserVO(ManEntity(this.gameObject.childrensGameObject[0].getComponent(ManEntity)).userVo);
               _loc4_.isKillBySelf = true;
               _loc4_.SetHp(0);
            }
            return;
         }
         var _loc8_:Number = 1;
         _loc8_ = _loc8_ + BattleModelManager.getIns().levelInfo.getScoreAdd();
         switch(deadEffectType)
         {
            case 0:
               if(this.gameObject.childrensGameObject.length > 0)
               {
                  this.gameObject.childrensGameObject[0].setPosition(this.GetPosition().clone());
                  _loc4_ = UserVO(ManEntity(this.gameObject.childrensGameObject[0].getComponent(ManEntity)).userVo);
                  _loc4_.SetHp(0);
               }
               break;
            case 1:
            case 2:
            case 3:
               BattleModelManager.getIns().levelInfo.addScore(deadEffectValue * _loc8_);
               _loc6_ = ApplicationFacade.getInstance().retrieveMediator("UIBattleTopLayer") as BattleTopLayerMediator;
               _loc1_ = _loc6_.getViewComponent() as BattleTopLayer;
               _loc5_ = GameFrame.battleModelManager.levelInfo.Config.mapURL;
               _loc5_ = AssetsURL.getMapURL(_loc5_) + ".swf";
               _loc12_ = AssetManager.getIns().getAsset(_loc5_);
               _loc3_ = _loc12_.getClass("mc_score") as Class;
               if(_loc3_)
               {
                  _loc7_ = new MovieClipAni(_loc3_,false);
                  _loc7_.display.mc_num.gotoAndStop(deadEffectValue * _loc8_);
                  _loc13_ = this.gameObject.localToGlobal(new Point());
                  _loc7_.display.x = _loc13_.x;
                  _loc7_.display.y = _loc13_.y;
                  _loc1_.addChild(_loc7_.display);
               }
               break;
            case 4:
               _loc9_ = 0;
               while(_loc9_ < GameFrame.battleModelManager.levelInfo.users.length)
               {
                  _loc10_ = UserVO(GameFrame.battleModelManager.levelInfo.users[_loc9_]);
                  if(_loc10_)
                  {
                     _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(_loc10_) as GameObject;
                     if(_loc2_)
                     {
                        _loc11_ = _loc2_.getComponent(ManEntity) as ManEntity;
                        if(_loc11_)
                        {
                           BuffManager.getIns().createBuffs(deadEffectValue,this,_loc11_);
                           break;
                        }
                     }
                  }
                  _loc9_++;
               }
               break;
            case 5:
            case 7:
               BattleModelManager.getIns().levelInfo.addTime(deadEffectValue);
               break;
            case 6:
               if(!_screenBuffGameObject)
               {
                  _screenBuffGameObject = GameObject.FindGameObjectByName("全屏buff");
               }
               if(_screenBuffGameObject)
               {
                  _screenBuffGameObject.gameObject.active = true;
                  if(_buffTimer)
                  {
                     GameFrame.juggler.remove(_buffTimer);
                     _buffTimer = null;
                  }
                  _buffTimer = GameFrame.juggler.delayCall(delBuff,_screenBuffGameObject.objectVo.properties.buffTime);
               }
               break;
            case 8:
            case 9:
               BuffManager.getIns().createBuffs(deadEffectValue,this,null);
         }
      }
      
      private function delBuff() : void
      {
         _screenBuffGameObject.gameObject.active = false;
      }
      
      override protected function deadFade() : void
      {
      }
   }
}

