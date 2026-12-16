package viewers.entitys.enemys
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.entitys.EntityBase;
   import com.wdcgame.engine.model.ManConfigVO;
   import com.wdcgame.engine.model.ManResourceVO;
   import com.wdcgame.engine.model.SkillParam;
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.ywxgame.models.manager.DTManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.geom.Point;
   import localfix.LocalDemonTowerUI;
   import models.managers.UserModelManager;
   import models.vo.DropVO;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import prefabs.scripts.MonsterEntity;
   
   public class E8992 extends MonsterEntity
   {
      
      private var isDeading:Boolean;
      
      public function E8992(param1:Boolean, param2:ManConfigVO, param3:ManResourceVO, param4:Boolean, param5:Boolean, param6:int)
      {
         super(param1,param2,param3,param4,param5,param6);
      }
      
      override public function GoToDie() : void
      {
         var self:E8992;
         var url:String;
         var isMH:Boolean;
         var rqvo:RequestVO;
         if(LocalDemonTowerUI.chest(this,this.drop,this.GoToDie2,this.setCurrentState))
         {
            return;
         }
         if(this.isDeading)
         {
            return;
         }
         this.isDeading = true;
         self = this;
         url = "scene.demonTowerHandler.openTreasureDrop";
         isMH = GameFrame.battleModelManager.levelInfo.Config.isTeamThree() || GameFrame.battleModelManager.levelInfo.Config.isSingleThree();
         if(isMH)
         {
            url = "scene.copyHandler.getDungeonTreasureDropExt";
         }
         rqvo = new RequestVO(url,{});
         rqvo.alwaycallBackFunc = function(param1:Object):void
         {
            var _loc2_:Array = null;
            SimpleTextLog.getIns().log("e8992 openTreasureDrop------------->",JSON.stringify(param1));
            if(param1.code != 500)
            {
               if(param1.demonTower)
               {
                  DTManager.getIns().initData(param1.demonTower);
               }
               if(param1.dungeonTreasure)
               {
                  EveryDaySetting.getIns().initData(param1);
               }
               if(param1.hasOwnProperty("give"))
               {
                  _loc2_ = param1.give;
                  if(_loc2_.length == 0)
                  {
                     CreateComponent.createAutoWarnBar("没奖励",3,829);
                     setCurrentState("dead1");
                  }
                  else
                  {
                     setCurrentState("dead2");
                  }
                  self.drop(param1);
               }
               else
               {
                  setCurrentState("dead1");
               }
               if(param1.hasOwnProperty("consume"))
               {
                  ApplicationFacade.getInstance().sendNotification("CMD_CONSUME_ITEM",param1);
               }
               self.GoToDie2();
            }
            else
            {
               self.GoToDie2();
            }
         };
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",rqvo);
      }
      
      public function ReSet() : void
      {
         this.isDie = false;
         this.userVo.SetHp(1);
         this.userVo.isDie = false;
         this.isDeading = false;
      }
      
      private function GoToDie2() : void
      {
         super.GoToDie();
      }
      
      private function drop(param1:Object) : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:DropVO = null;
         var _loc6_:DropParamBase = null;
         if(param1.hasOwnProperty("give"))
         {
            _loc3_ = param1.give;
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc4_ = _loc3_[_loc5_];
               if(_loc4_)
               {
                  _loc2_ = new DropVO();
                  _loc2_.buildFromObject(_loc4_);
                  _loc2_.index = _loc4_.dropIndex;
                  _loc2_.DropIndex = _loc4_.dropIndex;
                  _loc6_ = new DropParamBase(_loc2_,this.gameObject.Position,this.gameObject.localToGlobal(new Point()),UserModelManager.getIns().playerUserVo1.userId);
                  ApplicationFacade.getInstance().sendNotification("cmdDropItem",_loc6_);
               }
               _loc5_++;
            }
         }
      }
      
      override protected function deadFade() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(GameFrame.battleModelManager.levelInfo)
         {
            if(GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0)
            {
               _loc2_ = false;
            }
            _loc1_ = GameFrame.battleModelManager.levelInfo.Config.isTeamThree() || GameFrame.battleModelManager.levelInfo.Config.isSingleThree();
            if(_loc1_)
            {
               _loc2_ = false;
            }
         }
         if(_loc2_)
         {
            super.deadFade();
         }
      }
      
      override public function isCanHurtBy(param1:SkillParam, param2:EntityBase, param3:EntityBase) : Boolean
      {
         var _loc4_:Boolean = true;
         if(param2 && param2.userVo.isMe == false)
         {
            _loc4_ = false;
         }
         return _loc4_;
      }
   }
}

