package modules.pvpMatch
{
   import com.ywxgame.models.manager.PvpMatchManager;
   import models.GameData;
   import models.configs.CommonConfig;
   import modules.BasicModule;
   
   public class PvpMatchModule extends BasicModule
   {
      
      private var myItem:Item;
      
      private var hisItem:Item;
      
      public var isVideo:Boolean;
      
      public function PvpMatchModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         myItem = this.createItem("item0");
         hisItem = this.createItem("item1");
         if(!this.isVideo)
         {
            myItem.setData(userVo);
         }
         this.createTitleText(440,158,61,String(CommonConfig.pvp - 1),0,"center",24,16777164);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:Number = NaN;
         var _loc4_:Object = param1[0];
         var _loc6_:Object = param1[1];
         var _loc2_:* = _loc4_.fightPower;
         var _loc3_:* = _loc6_.fightPower;
         if(_loc2_ < _loc3_)
         {
            _loc5_ = _loc2_ / _loc3_;
            if(_loc5_ < CommonConfig.PVPcorrection)
            {
            }
         }
         else
         {
            _loc5_ = _loc3_ / _loc2_;
            if(_loc5_ < CommonConfig.PVPcorrection)
            {
            }
         }
         if(_loc4_.playerId == GameData.uid)
         {
            myItem.update(_loc2_,_loc4_);
            hisItem.update(_loc3_,_loc6_);
            PvpMatchManager.getIns().setHisPvpVo(_loc6_);
         }
         else
         {
            myItem.update(_loc3_,_loc6_);
            hisItem.update(_loc2_,_loc4_);
            PvpMatchManager.getIns().setHisPvpVo(_loc4_);
         }
      }
      
      private function createItem(param1:String) : Item
      {
         var _loc2_:Item = new Item();
         _loc2_.setPanelByMc(mainPanel[param1]);
         return _loc2_;
      }
      
      public function match(param1:int) : void
      {
         hisItem.match(param1);
      }
      
      override public function dispose() : void
      {
         if(myItem)
         {
            myItem.dispose();
            myItem = null;
            hisItem.dispose();
            myItem = null;
         }
         super.dispose();
      }
   }
}

import com.ywxgame.face.IData;
import com.ywxgame.models.manager.FightPowerManager;
import com.ywxgame.models.manager.PvpMatchManager;
import com.ywxgame.models.manager.SeverStoreManager;
import com.ywxgame.models.vo.PvpSeasonVo;
import flash.display.MovieClip;
import flash.display.Sprite;
import flash.text.TextField;
import flash.utils.clearTimeout;
import flash.utils.setTimeout;
import models.GameData;
import models.vo.UserVO;
import models.vo.module.CreateRoleVo;
import models.vo.module.ItemVoManager;
import modules.basic.BasicItem;
import modules.utils.IconLoad;
import modules.utils.RoleLoad;
import modules.utils.Unify;
import org.moon.TextManager;
import org.moon.event.MoonEvent;

class Item extends BasicItem implements IData
{
   
   private var txtDes:TextField;
   
   private var container:MovieClip;
   
   private var roleLoad:RoleLoad;
   
   private var roleLoads:Array = [];
   
   private var roleLoadCount:int = 0;
   
   private var roleTime:Number;
   
   private var wenhaoIcon:MovieClip;
   
   private var paiweiIcon:Sprite;
   
   private var vo:PvpSeasonVo;
   
   private var _isStopAni:Boolean;
   
   private var isMy:Boolean = true;
   
   private var data:Object;
   
   public function Item()
   {
      super();
   }
   
   override protected function panelInitComplete() : void
   {
      this.container = this.mainPanel["container"];
      this.wenhaoIcon = this.mainPanel["icon"];
      this.paiweiIcon = new Sprite();
      txtName = this.createTextField(130,416,145,27,"center",20,16724736);
      txtDes = TextManager.createTextMultiline(116,445,250,150,18);
      this.addItem(txtName);
      this.addItem(txtDes);
      this.addItem(paiweiIcon,47,92);
      this.setName("？？？？");
   }
   
   private function setMyInfo(param1:Object) : void
   {
      var _loc2_:int = 0;
      if(mainPanel.parent)
      {
         if(param1)
         {
            this.setName(Unify.userName);
            _loc2_ = int(param1.p1);
            if(param1.p2 && SeverStoreManager.getIns().getTeamSelect() == 2)
            {
               _loc2_ = int(param1.p2);
            }
            this.setTextDes(_loc2_,vo.winProgress + "%",vo.winMax,vo.score);
            this.wenhaoIcon.visible = false;
         }
      }
   }
   
   private function setTextDes(param1:*, param2:*, param3:*, param4:*) : void
   {
      txtDes.appendText("战力：" + param1 + "\n");
      txtDes.appendText("胜率：" + param2 + "\n");
      txtDes.appendText("连胜：" + param3 + "\n");
      txtDes.appendText("积分：" + param4 + "\n");
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:UserVO = param1 as UserVO;
      var _loc2_:int = Unify.pvpCharId;
      vo = PvpMatchManager.getIns().myPvpVo;
      this.roleLoad = this.getRoleHead();
      this.loadRole(this.roleLoad,_loc2_);
      this.addPaiweiIcon(vo.level);
      if(!param1.hasOwnProperty("isVideo"))
      {
         FightPowerManager.getIns().getFightPower(setMyInfo);
      }
   }
   
   private function addPaiweiIcon(param1:int) : void
   {
      var _loc2_:String = isMy ? vo.pvpGarde.icon : "hideIcon.png";
      var _loc3_:IconLoad = new IconLoad();
      _loc3_.load(_loc3_.getIconUrlByType("pvpMatch",_loc2_));
      this.paiweiIcon.addChild(_loc3_);
   }
   
   public function update(param1:*, param2:Object) : void
   {
      var _loc3_:int = 0;
      this.stopAnimation();
      _isStopAni = true;
      vo = new PvpSeasonVo();
      vo.buildFromObject(param2.pvpSeason);
      this.setName(param2.name);
      txtDes.text = "";
      var _loc6_:String = vo.winProgress + "%";
      var _loc5_:* = vo.winMax;
      var _loc4_:* = vo.score;
      if(param2.isVideo)
      {
         this.data = param2;
         this.loadAllRole();
         wenhaoIcon.visible = false;
      }
      else
      {
         isMy = param2.playerId == GameData.uid;
         if(isMy == false)
         {
            param1 = _loc6_ = _loc5_ = _loc4_ = "？？";
            this.setName("？？？？");
            container.visible = false;
            wenhaoIcon.visible = true;
         }
      }
      this.setTextDes(param1,_loc6_,_loc5_,_loc4_);
      if(this.roleLoads.length > 0)
      {
         _loc3_ = Unify.getRoleFrame(param2.charId) - 1;
         container.removeChildren();
         container.addChild(roleLoads[_loc3_]);
      }
      this.addPaiweiIcon(vo.level);
   }
   
   private function getRoleHead() : RoleLoad
   {
      var _loc1_:RoleLoad = new RoleLoad();
      container.removeChildren();
      container.addChild(_loc1_);
      _loc1_.isCenter = true;
      return _loc1_;
   }
   
   private function loadRole(param1:RoleLoad, param2:int) : void
   {
      var _loc3_:int = Unify.getRoleIdChange(param2);
      if(param1)
      {
         param1.setIdAndName(_loc3_,"pvpRole");
      }
   }
   
   public function stopAnimation() : void
   {
      clearTimeout(roleTime);
   }
   
   private function playAnimation() : void
   {
      var _loc1_:int = 0;
      if(data && this.data.hasOwnProperty("isVideo"))
      {
         wenhaoIcon.visible = false;
         _loc1_ = Unify.getRoleFrame(data.charId) - 1;
         container.addChild(roleLoads[_loc1_]);
         return;
      }
      if(_isStopAni)
      {
         return;
      }
      this.stopAnimation();
      roleTime = setTimeout(playAnimation,100);
      container.removeChildren();
      if(roleLoadCount >= roleLoads.length)
      {
         roleLoadCount = 0;
      }
      container.addChild(roleLoads[roleLoadCount++]);
   }
   
   public function match(param1:int) : void
   {
      _isStopAni = false;
      wenhaoIcon.visible = param1 == 0;
      if(param1 == 1)
      {
         if(roleLoads.length == 0)
         {
            this.loadAllRole();
         }
         else
         {
            this.playAnimation();
         }
      }
      else
      {
         this.stopAnimation();
         container.removeChildren();
      }
   }
   
   protected function loadAllRole() : void
   {
      var _loc3_:int = 0;
      var _loc2_:CreateRoleVo = null;
      var _loc1_:RoleLoad = null;
      this.paiweiIcon.x = 280;
      var _loc4_:Array = ItemVoManager.getIns().getConfigVosByKey("CreateRole");
      if(data && data.hasOwnProperty("isVideo"))
      {
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            if(_loc2_.isUse == 1)
            {
               _loc1_ = this.getRoleHead();
               roleLoads.push(_loc1_);
               _loc1_.newAddEventListener("complete",onComplete);
            }
            _loc3_++;
         }
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            _loc1_ = roleLoads[_loc3_];
            this.loadRole(_loc1_,_loc2_.roleId);
            _loc3_++;
         }
      }
      else
      {
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            if(_loc2_.isUse == 1)
            {
               _loc1_ = this.getRoleHead();
               roleLoads.push(_loc1_);
               _loc1_.newAddEventListener("complete",onComplete);
               this.loadRole(_loc1_,_loc2_.roleId);
            }
            _loc3_++;
         }
      }
   }
   
   protected function onComplete(param1:MoonEvent) : void
   {
      roleLoadCount = Number(roleLoadCount) + 1;
      param1.currentTarget.scaleX = -1;
      if(roleLoadCount >= roleLoads.length)
      {
         playAnimation();
      }
   }
   
   override public function dispose() : void
   {
      var _loc2_:int = 0;
      var _loc1_:RoleLoad = null;
      this.stopAnimation();
      if(roleLoads)
      {
         _loc2_ = 0;
         while(_loc2_ < roleLoads.length)
         {
            _loc1_ = roleLoads[_loc2_];
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         roleLoads = null;
      }
      if(roleLoad)
      {
         roleLoad.removeFromParent(true);
         roleLoad = null;
      }
      super.dispose();
   }
}
