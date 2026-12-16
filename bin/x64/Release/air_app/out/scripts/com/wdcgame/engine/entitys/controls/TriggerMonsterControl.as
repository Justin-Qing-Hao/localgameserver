package com.wdcgame.engine.entitys.controls
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.display.IComponent;
   import com.wdcgame.engine.managers.ManCreateManager;
   import com.wdcgame.engine.managers.TriggerMonsterVO;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.frame.ApplicationFacade;
   import models.constants.BattleConst;
   
   public class TriggerMonsterControl extends ComponentBase
   {
      
      private var body:IComponent;
      
      private var _objectVo:TriggerMonsterVO;
      
      protected var _enters:Vector.<GameObject> = new Vector.<GameObject>();
      
      private var deleteByShowStageWin:Boolean;
      
      private var _hasEnter:Boolean;
      
      public function TriggerMonsterControl(param1:TriggerMonsterVO)
      {
         this._objectVo = param1;
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         body = this.gameObject.getComponent(RigidBody) as RigidBody;
      }
      
      override public function OnSensorEnter(param1:Collision2D) : void
      {
         var _loc5_:Array = null;
         var _loc2_:Vector.<String> = undefined;
         var _loc7_:int = 0;
         var _loc4_:String = null;
         var _loc6_:Vector.<UserVOBase> = undefined;
         var _loc3_:GameObject = null;
         super.OnSensorEnter(param1);
         if(param1.body == this.body)
         {
            _loc5_ = this._objectVo.whoTriggerTag;
            _loc2_ = param1.otherGameObject.tags;
            _loc7_ = 0;
            while(_loc7_ < _loc2_.length)
            {
               _loc4_ = _loc2_[_loc7_];
               if(_loc5_.indexOf(_loc4_) > -1)
               {
                  _enters.push(param1.otherGameObject);
                  if(this._objectVo.properties.hasOwnProperty("allIn"))
                  {
                     if(this._objectVo.properties["allIn"])
                     {
                        _loc6_ = GameFrame.battleModelManager.levelInfo.users;
                        _loc7_ = 0;
                        while(_loc7_ < _loc6_.length)
                        {
                           if(!(!_loc6_[_loc7_] || _loc6_[_loc7_].isDie || _loc6_[_loc7_].isNotJoinBattle))
                           {
                              _loc3_ = GameFrame.battleModelManager.getEntityByUservoId(_loc6_[_loc7_].Id);
                              if(_enters.indexOf(_loc3_) < 0)
                              {
                                 return;
                              }
                           }
                           _loc7_++;
                        }
                     }
                  }
                  TriggerIn(param1.otherGameObject);
                  break;
               }
               _loc7_++;
            }
         }
      }
      
      override public function OnSensorExit(param1:Collision2D) : void
      {
         var _loc2_:int = 0;
         super.OnSensorExit(param1);
         if(param1.body == this.body)
         {
            _loc2_ = _enters.indexOf(param1.otherGameObject);
            if(_loc2_ > -1)
            {
               _enters.splice(_loc2_,1);
            }
         }
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         super.TriggerIn(param1);
         onEnter();
      }
      
      private function onEnter() : void
      {
         var _loc5_:int = 0;
         var _loc1_:String = null;
         var _loc3_:GameObject = null;
         this._hasEnter = true;
         this.deleteByShowStageWin = false;
         if(this._objectVo.properties.hasOwnProperty("deleteByShowStageWin"))
         {
            this.deleteByShowStageWin = true;
         }
         if(this.deleteByShowStageWin)
         {
            if(GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.isWin)
            {
               this.gameObject.FlagDelete();
               return;
            }
         }
         var _loc2_:TriggerMonsterVO = this.gameObject.data as TriggerMonsterVO;
         ManCreateManager.getIns().Trigger(_loc2_);
         this.gameObject.Destroy();
         var _loc4_:Array = this._objectVo.triggerNames;
         if(_loc4_)
         {
            _loc5_ = 0;
            _loc5_ = 0;
            while(_loc5_ < _loc4_.length)
            {
               _loc1_ = _loc4_[_loc5_];
               _loc3_ = GameObject.FindGameObjectByName(_loc1_);
               if(_loc3_)
               {
                  _loc3_.TriggerIn(this.gameObject);
               }
               _loc5_++;
            }
         }
      }
      
      override public function Destroy() : void
      {
         var _loc1_:TriggerMonsterVO = null;
         var _loc2_:int = 0;
         if(!this._hasEnter)
         {
            _loc1_ = this.gameObject.data as TriggerMonsterVO;
            if(_loc1_)
            {
               _loc2_ = 0;
               while(_loc2_ < _loc1_.points.length)
               {
                  ManCreateManager.getIns().removeBirth(_loc1_.points[_loc2_]);
                  _loc2_++;
               }
               ManCreateManager.getIns().removeTrigger(_loc1_.name);
            }
            ApplicationFacade.getInstance().sendNotification(BattleConst.NF_UPDATE_MOONSTER_BIRTH);
         }
         super.Destroy();
      }
   }
}

