package models.managers
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Singleton;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   
   public class PetLeiTaiManager extends Singleton
   {
      
      private static const TeamNum:Array = [16,8,4,2];
      
      private var _currTeamData:Object;
      
      private var _areaData:Object;
      
      private var _teams:Array;
      
      private var _groupId:String;
      
      private var _team1:int;
      
      private var _team2:int;
      
      private var _group:int;
      
      private var _area:int = 0;
      
      private var isSee:Boolean;
      
      private var _seeData:Object;
      
      private var startTime:int;
      
      public function PetLeiTaiManager()
      {
         super();
      }
      
      public static function getIns() : PetLeiTaiManager
      {
         return Singleton.getIns(PetLeiTaiManager);
      }
      
      public function startFinal() : void
      {
         var _loc1_:RequestVO = new RequestVO("scene.petWorldCupHandler.getPetWorldCupData",{"area":0},this.getPetWorldCupData);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc1_);
         this.startTime = getTimer();
      }
      
      private function getPetWorldCupData(param1:*) : void
      {
         if(param1.code == 200)
         {
            this.getPetWorldCupAreaData(param1);
         }
      }
      
      public function start(param1:Boolean, param2:Boolean) : void
      {
         if(param1)
         {
            this._area = 0;
         }
         param2 = param2;
         trace("this._area",this._area);
         var _loc3_:RequestVO = new RequestVO("scene.petWorldCupHandler.getPetWorldCupAreaData",{"area":this._area},this.getPetWorldCupAreaData);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc3_);
         this.startTime = getTimer();
      }
      
      private function getPetWorldCupAreaData(param1:Object) : void
      {
         this._areaData = param1;
         SimpleTextLog.getIns().log("getPetWorldCupAreaData",JSON.stringify(param1));
         var _loc4_:Object = this._areaData.data[this._areaData.group].battle;
         this._group = param1.group;
         this._teams = [];
         var _loc5_:int = 0;
         while(_loc5_ < TeamNum[this._group])
         {
            this._teams.push(_loc5_);
            _loc5_++;
         }
         var _loc6_:Array = this._teams;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         while(_loc6_.length > 0)
         {
            _loc3_ = _loc6_.shift();
            _loc2_ = _loc6_.pop();
            if(!_loc4_.hasOwnProperty(this._group + "_" + _loc3_ + "_" + _loc2_))
            {
               trace("no",this._group + "_" + _loc3_ + "_" + _loc2_);
               break;
            }
            _loc3_ = _loc2_ = 0;
         }
         if(_loc6_.length == 0 && _loc3_ == 0 && _loc2_ == 0)
         {
            trace("完成了","area=" + this._area,"group=" + this._group);
            if(this._areaData.isFinal)
            {
               trace("决赛打完了");
               CreateComponent.createAutoWarnBar("决赛打完了");
            }
            else if(this._area < 15)
            {
               this._area++;
               this.start(false,this.isSee);
               return;
            }
         }
         else
         {
            trace("t1=" + _loc3_,"t2=" + _loc2_);
            this.begin(_loc3_,_loc2_);
         }
      }
      
      private function begin(param1:int, param2:int) : void
      {
         if(this.isSee)
         {
            return;
         }
         this._groupId = this._areaData.group + "_" + param1 + "_" + param2;
         trace("=========begin","area=" + this._area,"this._groupId=" + this._groupId);
         this._team1 = param1;
         this._team2 = param2;
         var _loc3_:String = "scene.petWorldCupHandler.beginPetWorldCupAreaBattle";
         if(this._areaData.isFinal)
         {
            _loc3_ = "scene.petWorldCupHandler.beginPetWorldCupBattle";
         }
         var _loc4_:RequestVO = new RequestVO(_loc3_,{
            "group":this._areaData.group,
            "area":this._areaData.area,
            "groupId":this._groupId
         },this.beginPetWorldCupAreaBattle);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc4_);
      }
      
      private function beginPetWorldCupAreaBattle(param1:Object) : void
      {
         var _loc2_:int = 0;
         _currTeamData = param1;
         _currTeamData.message = {};
         _loc2_ = 0;
         while(_loc2_ < _currTeamData.data.length)
         {
            _currTeamData.data[_loc2_] = JSON.parse(_currTeamData.data[_loc2_]);
            _loc2_++;
         }
         this.fight();
      }
      
      public function fight() : void
      {
         if(!_currTeamData.result)
         {
            _currTeamData.result = [];
         }
         SimpleTextLog.getIns().log("===========开打回合=" + (_currTeamData.result.length + 1),"area=" + this._area,"this._groupId=" + this._groupId);
         _currTeamData.message.randomSeed = int(Math.random() * 100000);
         CommandModelManager.goToBattle(50070,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,_currTeamData);
      }
      
      public function seefightLocal(param1:Object, param2:Object) : void
      {
         this._seeData = param1;
         SimpleTextLog.getIns().log(JSON.stringify(param1));
         this.beginPetWorldCupAreaBattle2(param2);
      }
      
      public function seefight(param1:Object) : void
      {
         this._seeData = param1;
         SimpleTextLog.getIns().log(param1);
         var _loc4_:int = int(String(param1.groupId).split("_")[0]);
         var _loc2_:String = "scene.petWorldCupHandler.beginPetWorldCupAreaBattle";
         if(param1.isFinal)
         {
            _loc2_ = "scene.petWorldCupHandler.beginPetWorldCupBattle";
         }
         var _loc3_:RequestVO = new RequestVO(_loc2_,{
            "group":_loc4_,
            "area":param1.area,
            "groupId":param1.groupId
         },this.beginPetWorldCupAreaBattle2);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function beginPetWorldCupAreaBattle2(param1:*) : void
      {
         var i:int;
         var func:*;
         var res:* = param1;
         res.message = {};
         i = 0;
         while(i < res.data.length)
         {
            res.data[i] = JSON.parse(res.data[i]);
            i = i + 1;
         }
         res.message.randomSeed = this._seeData.battle.rnd;
         res.message.cg = this._seeData.battle.cg;
         res.see = true;
         SimpleTextLog.getIns().log("res.message.cg=" + res.message.cg);
         SimpleTextLog.getIns().log("ModelManager.CurrCg=" + ModelManager.CurrCg);
         func = function():void
         {
            CommandModelManager.goToBattle(50070,UserModelManager.getIns().getCurretPlayerInfo().pMode,false,1,res);
         };
         if(res.message.cg)
         {
            CGModelManager.isUse = res.message.cg != ModelManager.CurrCg;
         }
         if(res.message.cg && res.message.cg != ModelManager.CurrCg && !CGModelManager.getIns().hasCg(res.message.cg))
         {
            ApplicationFacade.getInstance().sendNotification("nfLoadingAssets",[0,0,0]);
            CGModelManager.getIns().loadCg(res.message.cg,func);
            return;
         }
         func();
      }
      
      public function fightEnd(param1:Boolean) : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc5_:RequestVO = null;
         if(!_currTeamData.result)
         {
            _currTeamData.result = [];
         }
         _currTeamData.result.push({
            "rnd":_currTeamData.message.randomSeed,
            "win":(param1 ? this._team1 : this._team2),
            "fail":(!param1 ? this._team1 : this._team2),
            "cg":ModelManager.CurrCg
         });
         SimpleTextLog.getIns().log("isWin=" + param1);
         SimpleTextLog.getIns().log("_currTeamData.result",JSON.stringify(_currTeamData.result));
         if(_currTeamData.result.length >= 3)
         {
            _loc8_ = 0;
            _loc7_ = 0;
            _loc6_ = 0;
            while(_loc6_ < _currTeamData.result.length)
            {
               if(_currTeamData.result[_loc6_].win == this._team1)
               {
                  _loc8_++;
               }
               else
               {
                  _loc7_++;
               }
               _loc6_++;
            }
            _loc4_ = this._team1;
            _loc2_ = this._team2;
            if(_loc7_ > _loc8_)
            {
               _loc4_ = this._team2;
               _loc2_ = this._team1;
            }
            SimpleTextLog.getIns().log("发送",this._team1,this._team2);
            _loc3_ = "scene.petWorldCupHandler.endPetWorldCupAreaBattle";
            if(this._areaData.isFinal)
            {
               _loc3_ = "scene.petWorldCupHandler.endPetWorldCupBattle";
            }
            _loc5_ = new RequestVO(_loc3_,{
               "area":this._areaData.area,
               "groupId":this._groupId,
               "win":_loc4_,
               "fail":_loc2_,
               "result":_currTeamData.result
            },null,this.endPetWorldCupAreaBattle);
            ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc5_);
         }
         else
         {
            setTimeout(this.fight,1000);
         }
      }
      
      private function endPetWorldCupAreaBattle(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         if(param1.error)
         {
            CreateComponent.createAutoWarnBar(param1.error);
         }
         if(this._teams.length == 0)
         {
            if(this._group == 0)
            {
               SimpleTextLog.getIns().log(this._group + "-16强打完了");
            }
            if(this._group == 1)
            {
               SimpleTextLog.getIns().log(this._group + "-8强打完了");
            }
            if(this._group == 2)
            {
               SimpleTextLog.getIns().log(this._group + "-4强打完了");
            }
            if(this._group == 3)
            {
               SimpleTextLog.getIns().log(this._group + "-2强打完了");
            }
            SimpleTextLog.getIns().log("耗时=" + int((getTimer() - this.startTime) / 1000));
            if(this._areaData.isFinal)
            {
               SimpleTextLog.getIns().log("决赛打完了");
               return;
            }
            this._area++;
            if(this._area >= 16)
            {
               SimpleTextLog.getIns().log("所有16区打完了");
               return;
            }
            this.start(false,this.isSee);
         }
         else
         {
            _loc3_ = 0;
            _loc2_ = 0;
            _loc3_ = this._teams.shift();
            _loc2_ = this._teams.pop();
            this.begin(_loc3_,_loc2_);
         }
      }
   }
}

