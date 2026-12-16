package modules.tongtianRiver.view
{
   import com.ywxgame.models.manager.TTRManager;
   import com.ywxgame.models.vo.tongtianRiver.TTRShipVo;
   import flash.text.TextField;
   import models.GameData;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.TongtianRiverEscortTargetVo;
   import models.vo.module.TongtianRiverVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.utils.Scale9Image;
   
   public class TTRTip extends BasicView
   {
      
      protected var shipVo:TTRShipVo;
      
      protected var image:Scale9Image;
      
      protected var txtName:TextField;
      
      protected var txtLevel:TextField;
      
      protected var txtTitle:TextField;
      
      protected var txtValue:TextField;
      
      protected var txtTip1:TextField;
      
      protected var txtTip2:TextField;
      
      public function TTRTip(param1:String)
      {
         super();
         this.moduleName = param1;
         this.mainPanel = this.getMovieClip("tipPanel");
         image = new Scale9Image(mainPanel);
         this.addChild(image);
         image.width = 260;
         image.height = 300;
         this.createTxt();
      }
      
      private function createTxt() : void
      {
         txtName = this.createTextField(17,15,124,28,"left",20,4924178);
         txtLevel = this.createTextField(180,18,60,25,"left",18,12535586);
         txtTitle = TextManager.createTextMultiline(17,50,180,200,16,8337179);
         txtValue = TextManager.createTextMultiline(90,50,180,200,16,3891676);
         this.addChild(txtTitle);
         this.addChild(txtValue);
         txtTitle.appendText("战舰等级：\n");
         txtTitle.appendText("护送目标：\n");
         txtTitle.appendText("所属联盟：\n");
         txtTitle.appendText("护送守护：\n");
         txtTitle.appendText("被拦次数：\n");
         txtTitle.appendText("剩余时间：\n");
         txtTitle.appendText("护送奖励：\n");
         txtTip1 = TextManager.createTextMultiline(17,235,230,50,16,13504523);
         txtTip2 = TextManager.createTextMultiline(17,285,230,23,16,10120085);
         this.addChild(txtTip1);
         this.addChild(txtTip2);
      }
      
      public function setData(param1:Object) : void
      {
         shipVo = param1 as TTRShipVo;
         this.visible = false;
         var _loc2_:RequestProxy = new RequestProxy();
         _loc2_.sendMessage("scene.tongtianHandler.getRobEvent",backFun,{"targetId":shipVo.uid});
      }
      
      protected function backFun(param1:Object) : void
      {
         var _loc12_:int = 0;
         var _loc8_:Object = null;
         var _loc6_:Array = null;
         var _loc9_:String = null;
         var _loc3_:Number = NaN;
         shipVo.robEvents = param1.event;
         var _loc5_:Number = (shipVo.endTime - GameData.serverTime) / 1000;
         _loc5_ = _loc5_ > 0 ? _loc5_ : 0;
         var _loc11_:String = DateModelManager.getIns().getTimeFormatByNum(_loc5_,":",2);
         var _loc10_:TongtianRiverEscortTargetVo = Unify.vo(shipVo.goodId,"TongtianRiverEscortTarget") as TongtianRiverEscortTargetVo;
         var _loc4_:String = shipVo.robEvents.length + "/" + TTRManager.getIns().commonVo.robMax;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         _loc12_ = 0;
         while(_loc12_ < shipVo.robEvents.length)
         {
            _loc8_ = JSON.parse(shipVo.robEvents[_loc12_]);
            _loc7_ += Math.ceil(_loc10_.moneyNum * _loc8_.spoils);
            _loc2_ += Math.ceil(_loc10_.propNum * _loc8_.spoils);
            _loc12_++;
         }
         _loc7_ = _loc10_.moneyNum - _loc7_;
         _loc2_ = _loc10_.propNum - _loc2_;
         txtName.text = Unify.getSimpleString(shipVo.userDataVo.name);
         txtLevel.text = "等级" + shipVo.userDataVo.level;
         txtValue.text = "";
         txtValue.appendText(shipVo.shipId + "\n");
         txtValue.appendText(_loc10_.name + "\n");
         txtValue.appendText((shipVo.userDataVo.leagueName || "无") + "\n");
         txtValue.appendText(Unify.getSimpleString(shipVo.hireName) + "\n");
         txtValue.appendText(_loc4_ + "\n");
         txtValue.appendText(_loc11_ + "\n");
         txtValue.appendText(_loc10_.moneyName + "x" + _loc7_ + "," + _loc10_.propName + "x" + _loc2_ + "\n");
         this.visible = true;
         if(Unify.uidIsMySelf(shipVo.uid))
         {
            image.height = 240;
            this.txtTip1.text = "";
            this.txtTip2.text = "";
            txtTitle.height = txtValue.height = 180;
         }
         else
         {
            txtTitle.height = txtValue.height = 200;
            _loc6_ = Unify.tip(645).split(";");
            _loc9_ = "";
            if(shipVo.isFirstArea)
            {
               _loc9_ = _loc6_[0];
            }
            else if(shipVo.isThirdArea)
            {
               _loc9_ = _loc6_[2];
            }
            else
            {
               _loc9_ = _loc6_[1];
            }
            this.txtTip1.htmlText = Unify.tip(644);
            this.txtTip2.htmlText = _loc9_;
            txtTitle.appendText("请教获得：\n");
            _loc3_ = computeRobLevelRewardPercent(UserModelManager.getIns().playerUserVo1.level - shipVo.userDataVo.level);
            _loc7_ = Math.ceil(_loc10_.moneyNum * _loc3_);
            _loc2_ = Math.ceil(_loc10_.propNum * _loc3_);
            txtValue.htmlText += TipsManager.red("经书x" + _loc7_ + "," + _loc10_.propName + "x" + _loc2_ + "\n");
            image.height = 330;
         }
      }
      
      private function computeRobLevelRewardPercent(param1:Number) : Number
      {
         var robLevelReward:Array;
         var robLevelRewardMap:Object;
         var deltaLevel:Number = param1;
         var tongtianRiverCfg:TongtianRiverVo = TTRManager.getIns().commonVo;
         if(!tongtianRiverCfg)
         {
            return 0;
         }
         robLevelReward = (tongtianRiverCfg["robLevelReward"] + "").split(";");
         robLevelRewardMap = {};
         robLevelReward.map(function(param1:*, param2:*, param3:*):void
         {
            var _loc4_:Array = param1.split(",");
            robLevelRewardMap[_loc4_[0]] = parseFloat(_loc4_[1]);
         });
         return robLevelRewardMap[deltaLevel] || 0;
      }
   }
}

