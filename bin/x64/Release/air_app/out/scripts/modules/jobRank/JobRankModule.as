package modules.jobRank
{
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.manager.RedPointManager;
   import controllers.ClickRoleHead;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.CreateRoleVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.jobRank.model.JobRankProxy;
   import modules.utils.CreateComponent;
   import modules.utils.DisplayObjectTips;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class JobRankModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      private var txtName:TextField;
      
      private var txtRank:TextField;
      
      private var txtFight:TextField;
      
      private var txtTip:TextField;
      
      private var btnTip:SimpleButton;
      
      private var objTip:DisplayObjectTips;
      
      private var myHead:RoleLoad;
      
      private var myInfo:Object;
      
      private var container:MovieClip;
      
      private var currIndex:int = 0;
      
      public function JobRankModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         container = mainPanel.head.head;
         btnTip = getBtn("btnTip");
         objTip = new DisplayObjectTips();
         createText();
         createTabbar();
         updateRed();
      }
      
      private function createText() : void
      {
         txtName = createTextField(330,84,114,25,"left",18,0);
         txtRank = createTextField(507,84,114,25,"left",18,0);
         txtFight = createTextField(630,84,114,25,"left",18,0);
         txtTip = createTextField(370,518,326,23,"center",16,0);
      }
      
      private function createTabbar() : void
      {
         var _loc6_:int = 0;
         var _loc5_:CreateRoleVo = null;
         var _loc4_:MovieClip = null;
         var _loc3_:McButton = null;
         var _loc1_:RoleLoad = null;
         tabbar = new McTabBar();
         var _loc7_:Array = ItemVoManager.getIns().getConfigVosByKey("CreateRole");
         var _loc2_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc5_ = _loc7_[_loc6_];
            if(_loc5_.isUse == 1)
            {
               _loc4_ = getMovieClip("btnmc");
               _loc3_ = new McButton();
               _loc3_.buttonmc = _loc4_;
               _loc3_.data = _loc5_.id;
               tabbar.addMcItem(_loc3_);
               _loc1_ = new RoleLoad();
               _loc1_.setIdAndName(_loc5_.roleId,"rankName",0.5);
               _loc1_.x = 22;
               _loc1_.y = 5;
               _loc4_.addChild(_loc1_);
               mainPanel.addChild(_loc4_);
               _loc2_.push(_loc4_);
            }
            _loc6_++;
         }
         _loc4_ = getMovieClip("btnmc");
         _loc3_ = new McButton();
         _loc3_.data = 0;
         _loc3_.buttonmc = _loc4_;
         tabbar.addMcItem(_loc3_);
         _loc1_ = new RoleLoad();
         _loc1_.load(_loc1_.getIconUrl("role/rankName_pet.png"),0,0,0.5,0.5);
         _loc1_.x = 22;
         _loc1_.y = 5;
         _loc4_.addChild(_loc1_);
         mainPanel.addChild(_loc4_);
         _loc2_.push(_loc4_);
         _loc4_ = getMovieClip("btnmc");
         _loc3_ = new McButton();
         _loc3_.data = 99;
         _loc3_.buttonmc = _loc4_;
         tabbar.addMcItem(_loc3_);
         _loc1_ = new RoleLoad();
         _loc1_.load(_loc1_.getIconUrl("role/rankName_newPlayer.png"),0,0,0.5,0.5);
         _loc1_.x = 22;
         _loc1_.y = 5;
         _loc4_.addChild(_loc1_);
         mainPanel.addChild(_loc4_);
         _loc2_.push(_loc4_);
         Unify.displayRank(_loc2_,1,0,3,125,72);
         tabbar.newAddEventListener("change",onTabbarChange);
         tabbar.tabbarIndex = Unify.getRoleFrame(UserModelManager.getIns().playerUserVo1.charId) - 1;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:McButton = tabbar.getMcButtonByIndex(tabbar.tabbarIndex);
         this.currIndex = Number(_loc2_.data);
         this.newDispatchEvent("event-click",this.currIndex);
         updateTitle(this.currIndex);
      }
      
      protected function updateTitle(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:MovieClip = mainPanel["title"];
         container.scaleX = container.scaleY = 0.53;
         var _loc5_:int = int(param1);
         if(_loc5_ == 0)
         {
            _loc2_.gotoAndStop(2);
            _loc4_ = 295;
            _loc3_ = 296;
            updatePet();
         }
         else
         {
            _loc2_.gotoAndStop(1);
            _loc4_ = 293;
            if(_loc5_ == 99)
            {
               _loc4_ = _loc3_ = 0;
               updateNewPlayer();
            }
            else
            {
               _loc3_ = 294;
               updateRole();
            }
         }
         if(_loc4_ != 0)
         {
            txtTip.text = ItemVoManager.getIns().getTipsContentById(_loc4_);
         }
         if(_loc3_ != 0)
         {
            updateObjTip(_loc3_,"");
         }
      }
      
      private function updateObjTip(param1:int, param2:*) : void
      {
         objTip.removeEvent(btnTip);
         objTip.addEvent(btnTip,param1,param2);
      }
      
      private function updatePet() : void
      {
         var _loc3_:Object = null;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc4_:String = null;
         if(myInfo == null)
         {
            return;
         }
         if(myInfo.hasOwnProperty("pet"))
         {
            setTextValue(int(myInfo.pet.rank),myInfo.pet.score);
            _loc3_ = JSON.parse(myInfo.pet.data);
            _loc2_ = int(_loc3_.petId);
            container.removeChildren();
            _loc1_ = int(_loc3_.facadeId || 0);
            getPetHead(container,_loc2_,_loc3_.sex,_loc1_);
            _loc4_ = _loc3_.petNickName;
            _loc4_ = _loc4_ != "" ? _loc4_ : ItemVoManager.getIns().getConfigVoById(_loc3_.petId,"Pet").name;
            txtName.text = _loc4_;
            container.scaleX = container.scaleY = 0.8;
         }
         else
         {
            txtRank.text = "未上榜";
            txtFight.text = " ";
            container.scaleX = container.scaleY = 0.53;
         }
      }
      
      public function updateRed() : void
      {
         var _loc1_:SimpleButton = this.getBtn("btnNewPlayer");
         if(mainPanel.red)
         {
            mainPanel.removeChild(mainPanel.red);
            mainPanel.red = null;
         }
         if(RedPointManager.jobRank)
         {
            mainPanel.red = Unify.redSprite;
            mainPanel.addChild(mainPanel.red);
            mainPanel.red.x = _loc1_.x + 5;
            mainPanel.red.y = _loc1_.y + 5;
         }
      }
      
      public function getMyNewPlayer(param1:Object) : void
      {
         myInfo.newPlayer = param1;
         updateNewPlayer();
      }
      
      private function updateNewTip() : void
      {
         var _loc1_:String = DateModelManager.getIns().getCreateTime(myInfo.newPlayer.createTime);
         var _loc3_:String = Unify.tip(1165,_loc1_);
         updateObjTip(0,_loc3_);
         var _loc2_:int = int(myInfo.newPlayer.diffDay);
         txtTip.text = Unify.tip(1170,_loc2_ > 0 ? _loc2_ : 0);
         if(_loc2_ <= 0)
         {
            txtTip.text = "已定榜";
         }
      }
      
      public function updateNewPlayer() : void
      {
         var _loc1_:RequestProxy = null;
         if(myInfo == null)
         {
            return;
         }
         if(!myInfo.newPlayer)
         {
            _loc1_ = new RequestProxy();
            _loc1_.sendMessage("scene.rankHandler.getMyRankNew",getMyNewPlayer,{});
            return;
         }
         updateRoleAndNewPlayer(myInfo.newPlayer);
         updateNewTip();
      }
      
      public function updateRole() : void
      {
         var _loc1_:int = this.currIndex;
         if(_loc1_ == 0)
         {
            updatePet();
         }
         else if(_loc1_ == 99)
         {
            updateRoleAndNewPlayer(myInfo.newPlayer);
         }
         else
         {
            updateRoleAndNewPlayer(myInfo);
         }
      }
      
      private function updateRoleAndNewPlayer(param1:Object) : void
      {
         var _loc2_:int = 0;
         if(!param1)
         {
            return;
         }
         if(ClickRoleHead.index == 0)
         {
            setTextValue(int(param1.p1.rank),param1.p1.score);
            _loc2_ = UserModelManager.getIns().playerUserVo1.charId;
         }
         else
         {
            setTextValue(int(param1.p2.rank),param1.p2.score);
            _loc2_ = UserModelManager.getIns().playerUserVo2.charId;
         }
         txtName.text = Unify.getUseName();
         var _loc3_:MovieClip = mainPanel.head.head;
         _loc3_.removeChildren();
         getRoleHead(_loc3_,_loc2_);
      }
      
      public function updateRank() : void
      {
         var _loc1_:int = 0;
         var _loc2_:MovieClip = mainPanel["title"];
         if(_loc2_.currentFrame == 1)
         {
            if(ClickRoleHead.index == 0)
            {
               setTextValue(int(myInfo.p1.rank),myInfo.p1.score);
               _loc1_ = UserModelManager.getIns().playerUserVo1.charId;
            }
            else
            {
               setTextValue(int(myInfo.p2.rank),myInfo.p2.score);
               _loc1_ = UserModelManager.getIns().playerUserVo2.charId;
            }
         }
         else if(myInfo.pet)
         {
            setTextValue(int(myInfo.pet.rank),myInfo.pet.score);
         }
      }
      
      private function setTextValue(param1:int, param2:int) : void
      {
         var _loc3_:int = 0;
         if(this.currIndex == 0)
         {
            param1 = JobRankProxy.checkRank(param1,param2);
         }
         else
         {
            _loc3_ = Unify.player.p1.charId;
            if(Number(String(_loc3_).substr(3)) == this.currIndex)
            {
               param1 = JobRankProxy.checkRank(param1,param2);
            }
         }
         param1 += 1;
         if(param1 == 0)
         {
            txtRank.text = "未上榜";
            txtFight.text = " ";
         }
         else
         {
            txtRank.text = "排名 " + param1;
            txtFight.text = "战力 " + param2;
         }
      }
      
      public function updateMyInfo(param1:Object) : void
      {
         myInfo = param1;
         updateRole();
         var _loc3_:int = tabbar.getButtons().length - 1;
         var _loc2_:MovieClip = tabbar.getMcButtonByIndex(_loc3_).buttonmc;
         _loc2_.visible = param1.oldRankId > 0;
      }
      
      protected function getRoleHead(param1:DisplayObjectContainer, param2:int) : RoleLoad
      {
         return CreateComponent.getRoleHead(param1,param2);
      }
      
      protected function getPetHead(param1:DisplayObjectContainer, param2:int, param3:int, param4:int) : RoleLoad
      {
         var _loc5_:int = 0;
         if(param4 > 0)
         {
            _loc5_ = PetHorseManager.getIns().getResourceId(param4,param3);
            return CreateComponent.getPetHeadByResourceId(param1,_loc5_);
         }
         return CreateComponent.getPetHead(param1,param2,param3);
      }
      
      override public function dispose() : void
      {
         if(objTip)
         {
            objTip.dispose();
            objTip = null;
         }
         super.dispose();
      }
   }
}

