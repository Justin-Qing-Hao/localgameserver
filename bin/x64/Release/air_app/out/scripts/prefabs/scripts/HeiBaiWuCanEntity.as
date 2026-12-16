package prefabs.scripts
{
   import com.wdcgame.engine.animation.MovieClipAnimator;
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.controls.TriggerMonsterControl;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.buff.BuffManager;
   import flash.display.MovieClip;
   import models.GameData;
   import models.proxys.NewBattleHander;
   import prefabs.Monster1;
   
   public class HeiBaiWuCanEntity extends ComponentBase
   {
      
      private var gHei:GameObject;
      
      private var gBai:GameObject;
      
      private var mArr:Array = [];
      
      private var _time1:Number = 0;
      
      private var _time2:Number = 0;
      
      private var _totalTime1:Number;
      
      private var _totalTime2:Number;
      
      private var mc:MovieClip;
      
      private var _isInit:Boolean;
      
      public function HeiBaiWuCanEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         _totalTime1 = this.gameObject.objectVo.properties.totalTime1;
         _totalTime2 = this.gameObject.objectVo.properties.totalTime2;
         _time1 = _totalTime1;
         var _loc1_:MovieClipAnimator = this.gameObject.getComponent(MovieClipAnimator) as MovieClipAnimator;
         mc = _loc1_.dict[""].display;
         mc.visible = false;
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc4_:ManEntity = null;
         var _loc3_:ManEntity = null;
         var _loc9_:GameObject = null;
         var _loc2_:TriggerMonsterControl = null;
         var _loc8_:GameObject = null;
         var _loc5_:Array = null;
         var _loc7_:int = 0;
         var _loc6_:GameObject = null;
         super.doInAdvance(param1);
         if(!gHei)
         {
            gHei = GameFrame.battleModelManager.getEntityByCharId(this.gameObject.objectVo.properties.hMid);
         }
         if(!gBai)
         {
            gBai = GameFrame.battleModelManager.getEntityByCharId(this.gameObject.objectVo.properties.bMid);
         }
         if(gHei)
         {
            _loc4_ = gHei.getComponent(ManEntity) as ManEntity;
         }
         if(gBai)
         {
            _loc3_ = gBai.getComponent(ManEntity) as ManEntity;
         }
         if(_loc4_)
         {
            _loc4_.userVo.nowProScore = 0;
            _loc4_.userVo.passiveProScore = 0;
         }
         if(_loc3_)
         {
            _loc3_.userVo.nowProScore = 0;
            _loc3_.userVo.passiveProScore = 0;
         }
         if(gHei && gBai)
         {
            _isInit = true;
            _loc4_ = gHei.getComponent(ManEntity) as ManEntity;
            _loc3_ = gBai.getComponent(ManEntity) as ManEntity;
            if(!_loc4_ && !_loc3_)
            {
               return;
            }
            if(_loc4_ && _loc3_ && _loc4_.isDie && _loc3_.isDie)
            {
               mc.visible = false;
               gHei.Destroy();
               gBai.Destroy();
               _loc9_ = GameObject.FindGameObjectByName("宝箱触发器");
               if(_loc9_)
               {
                  _loc2_ = _loc9_.getComponent(TriggerMonsterControl) as TriggerMonsterControl;
                  if(_loc2_)
                  {
                     _loc2_.TriggerIn(null);
                  }
               }
               _loc8_ = GameObject.FindGameObjectByName("出口");
               _loc8_.TriggerIn(null);
               if(this.gameObject.objectVo.properties.hasOwnProperty("allDeadTriggerNames"))
               {
                  _loc5_ = this.gameObject.objectVo.properties.allDeadTriggerNames.split(",");
                  _loc7_ = 0;
                  while(_loc7_ < _loc5_.length)
                  {
                     _loc6_ = GameObject.FindGameObjectByName(_loc5_[_loc7_]);
                     if(_loc6_)
                     {
                        _loc6_.TriggerIn(null);
                     }
                     _loc7_++;
                  }
               }
               return;
            }
            if(_loc4_ && _loc4_.GetCurrentActionState() != "skill4")
            {
               _time2 += param1;
               if(_time2 >= _totalTime2)
               {
                  _time2 = 0;
                  if(GameData.isDebug)
                  {
                     _totalTime2 = Math.random() * 2 + 2;
                  }
                  _loc4_.CanAI = false;
                  _loc4_.ClearCurrentAI();
                  _loc4_.PauseCurrentAI();
                  _loc4_.ToIdle();
                  _loc4_.ToAttack("skill4");
                  _loc3_.CanAI = false;
                  _loc3_.ClearCurrentAI();
                  _loc3_.PauseCurrentAI();
                  _loc3_.ToIdle();
                  _loc3_.ToAttack("skill4");
                  gBai.setPosition(gHei.Position.clone());
                  BuffManager.getIns().removeEntityBuffs(_loc4_,null);
                  BuffManager.getIns().removeEntityBuffs(_loc3_,null);
               }
            }
            if(_loc4_ && _loc3_ && _loc4_.GetCurrentActionState() == "skill4")
            {
               gBai.setPosition(gHei.Position.clone());
            }
            if(_isInit)
            {
               mc.visible = false;
               if(_loc4_.isDie && _loc3_.isDie)
               {
                  mc.visible = false;
                  return;
               }
               if(_loc4_.isDie && _loc3_.isDie == false)
               {
                  mc.txt_tip.text = "内白无常未死，黑无常重新复活";
                  this.update1(param1,_loc4_,1);
               }
               if(_loc3_ && _loc3_.isDie && _loc4_.isDie == false)
               {
                  mc.txt_tip.text = "内黑无常未死，白无常重新复活";
                  this.update1(param1,_loc3_,2);
               }
            }
         }
      }
      
      private function update1(param1:Number, param2:ManEntity, param3:int) : void
      {
         var _loc4_:String = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:GameObject = null;
         mc.visible = true;
         _time1 -= param1;
         mc.txt_jishi.text = int(_time1) + "";
         _time2 = 0;
         if(_time1 <= 0)
         {
            _time1 = _totalTime1;
            param2.userVo.SetHp(param2.userVo.hpMax * 0.3);
            param2.userVo.isDie = false;
            param2.userVo.otherData = {"boss":11};
            _loc4_ = param2.gameObject.name;
            _loc6_ = param2.gameObject.zSort;
            param2.gameObject.Destroy();
            try
            {
               NewBattleHander.getIns().removeBoss(param2.userVo);
            }
            catch(error:Error)
            {
            }
            _loc7_ = ResourceManager.getIns().getResourceByID(param2.manConfig.resourceId).resourceType;
            _loc5_ = ManCreateManager.getIns().Create(param2.userVo,param2.GetPosition().x,param2.GetPosition().y,param2.GetDirection().x,param2.userVo.charId,128,param2.userVo.campId,"monster",_loc7_,Monster1,true,_loc4_,_loc6_);
            _loc5_.addTags("man");
            param2 = _loc5_.getComponent(ManEntity) as ManEntity;
            if(param2)
            {
               param2.userVo.SetHp(param2.userVo.hpMax * 0.3);
            }
            if(param3 == 1)
            {
               this.gHei = null;
            }
            else if(param3 == 2)
            {
               this.gBai = null;
            }
            gHei = GameFrame.battleModelManager.getEntityByCharId(this.gameObject.objectVo.properties.hMid);
            gBai = GameFrame.battleModelManager.getEntityByCharId(this.gameObject.objectVo.properties.bMid);
            if(gHei && gBai)
            {
               this._time2 = this._totalTime2;
            }
         }
      }
   }
}

