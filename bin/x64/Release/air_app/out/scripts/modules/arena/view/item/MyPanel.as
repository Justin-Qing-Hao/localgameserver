package modules.arena.view.item
{
   import com.greensock.TweenLite;
   import com.ywxgame.models.manager.EveryWeekSetting;
   import com.ywxgame.models.manager.RecordUserManager;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.ChallengeRankRewardVo;
   import models.vo.module.ItemVoManager;
   import modules.arena.utils.ArenaConst;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.DisplayObjectTips;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class MyPanel extends BasicView
   {
      
      protected var txtShow:TextField;
      
      protected var txtName:TextField;
      
      protected var objTips:DisplayObjectTips;
      
      protected var data:Object;
      
      protected var rewardTipId:int = 275;
      
      public function MyPanel(param1:MovieClip)
      {
         mainPanel = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         txtShow = TextManager.createTextMultiline(32,126,163,202,16,0,false,0,11);
         mainPanel.addChild(txtShow);
         txtName = createTextField(56,15,118,25,"center",18,16777113);
         txtName.text = Unify.getSimpleString(RecordUserManager.getIns().useName);
         mainPanel.addChild(txtName);
      }
      
      public function updateMoney(param1:int) : void
      {
         var money:TextField;
         var value:int = param1;
         if(value > 0)
         {
            money = TextManager.createTextField(150,245,20,20,"left",16,16711680);
            money.text = "+" + value;
            mainPanel.addChild(money);
            TweenLite.to(money,3,{
               "y":money.y - 20,
               "alpha":0,
               "onComplete":(function():*
               {
                  var onCom:Function;
                  return onCom = function():void
                  {
                     if(money.parent)
                     {
                        money.parent.removeChild(money);
                     }
                  };
               })()
            });
         }
         if(data != null)
         {
            setData(data);
         }
      }
      
      protected function getValues() : Array
      {
         var _loc1_:int = int(data.self.index || 0);
         return [data.self.rank == -1 ? "未上榜" : data.self.rank + 1,data.self.totalScore || 0,data.self.p1 == null ? 0 : (_loc1_ == 0 ? data.self.p1.fightPower : data.self.p2.fightPower),data.self.battleScore || 0,Unify.arenaMoney,EveryWeekSetting.getIns().arenaWinNumCurr,UserModelManager.getIns().getCurretPlayerInfo().arenaWinNumTotal];
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
         this.updateText();
         this.setRoleHead();
         setTips(param1.self.rank);
         ArenaConst.isApply = param1.self.rank >= 0;
      }
      
      protected function updateText() : void
      {
         var _loc5_:int = 0;
         txtShow.text = "";
         var _loc4_:Array = ["#FF0000","#5F1E05","#5F1E05","#5F1E05","#5F1E05","#5F1E05","#5F1E05"];
         var _loc3_:Array = ["排名：","战功：","战力：","功勋：",moneyName,"当前连胜：","最高连胜："];
         var _loc1_:Array = getValues();
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            var _loc6_:int = _loc5_;
            var _loc7_:Number = _loc3_[_loc6_] + _loc1_[_loc5_];
            _loc3_[_loc6_] = _loc7_;
            _loc5_++;
         }
         var _loc2_:String = TipsManager.selectColors(_loc3_,_loc4_,true);
         txtShow.htmlText = _loc2_;
      }
      
      protected function setTips(param1:int) : void
      {
         var _loc9_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:ChallengeRankRewardVo = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc4_:Array = null;
         var _loc2_:String = null;
         var _loc3_:Boolean = rewardTipId == 275;
         objTips = new DisplayObjectTips();
         objTips.addEvent(getBtn("btnRefresh"),_loc3_ ? 1109 : 276);
         if(param1 == -1)
         {
            objTips.addEvent(getBtn("btnGet"),rewardTipId);
         }
         else
         {
            param1 += 1;
            _loc9_ = ItemVoManager.getIns().getConfigVosByKey("ChallengeRankReward");
            Unify.arraySortByParam(_loc9_,"id");
            _loc8_ = 0;
            while(_loc8_ < _loc9_.length)
            {
               _loc7_ = _loc9_[_loc8_];
               if(param1 == _loc7_.id)
               {
                  break;
               }
               if(param1 < _loc7_.id)
               {
                  _loc7_ = _loc9_[_loc8_];
                  break;
               }
               _loc8_++;
            }
            if(_loc7_)
            {
               if(_loc3_ && _loc7_.count == "-1")
               {
                  objTips.addEvent(getBtn("btnGet"),rewardTipId);
                  return;
               }
               _loc5_ = int(getSubType(_loc7_).split(";")[1]);
               _loc6_ = getCount(_loc7_).split(",");
               _loc4_ = [_loc6_[0]];
               _loc4_ = _loc4_.concat(_loc6_[1].split(";"));
               _loc2_ = "排名第" + param1 + "奖励：" + "\n";
               _loc2_ += moneyName + _loc4_[0] + "\n";
               _loc2_ += "灵魂：" + _loc4_[1] + "\n";
               if(_loc5_ != 0)
               {
                  _loc2_ += "道具：" + ItemVoManager.getIns().getPropName(_loc5_) + "x" + _loc4_[2];
               }
               objTips.addEvent(getBtn("btnGet"),0,_loc2_);
            }
            else
            {
               objTips.addEvent(getBtn("btnGet"),rewardTipId);
            }
         }
      }
      
      protected function getSubType(param1:ChallengeRankRewardVo) : String
      {
         return param1.subType;
      }
      
      protected function getCount(param1:ChallengeRankRewardVo) : String
      {
         return param1.count;
      }
      
      protected function get moneyName() : String
      {
         return Unify.getMoneyName("arenaMoney");
      }
      
      protected function setRoleHead() : void
      {
         getRoleHead(mainPanel.p1.head,data.self.p1.charId);
         if(data.self.p2)
         {
            getRoleHead(mainPanel.p2.head,data.self.p2.charId);
         }
         else
         {
            mainPanel.p1.x = 70;
            mainPanel.p2.visible = false;
         }
      }
      
      public function getRoleHead(param1:DisplayObjectContainer, param2:int) : RoleLoad
      {
         param1.removeChildren();
         return CreateComponent.getRoleHead(param1,param2);
      }
   }
}

