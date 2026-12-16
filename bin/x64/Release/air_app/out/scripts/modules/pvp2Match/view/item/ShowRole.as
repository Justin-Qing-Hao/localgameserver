package modules.pvp2Match.view.item
{
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.PvpMatchManager;
   import com.ywxgame.models.vo.PvpSeasonVo;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.RoleDisplay;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class ShowRole extends BasicView
   {
      
      protected var txtDes:TextField;
      
      protected var txtName:TextField;
      
      protected var container:MovieClip;
      
      protected var vo:PvpSeasonVo;
      
      protected var roleLoad:RoleLoad;
      
      protected var isInRoom:Boolean = false;
      
      protected var roleDisplay:RoleDisplay;
      
      public function ShowRole(param1:MovieClip, param2:Boolean = false)
      {
         this.container = param1;
         this.isInRoom = param2;
         super();
      }
      
      override protected function initialization() : void
      {
         this.createText();
         this.createRoleLoad();
         this.vo = PvpMatchManager.getIns().pvp2Vo;
         FightPowerManager.getIns().getFightPower(setMyInfo);
         this.addPaiweiIcon(vo.level);
      }
      
      protected function setMyInfo(param1:Object) : void
      {
         if(this.parent)
         {
            if(param1)
            {
               this.txtName.text = Unify.getSimpleString(Unify.userName);
               this.setTextDes(param1.p1,vo.winProgress + "%",vo.winMax,vo.score);
            }
         }
      }
      
      protected function setTextDes(param1:*, param2:*, param3:*, param4:*) : void
      {
         txtDes.text = "";
         txtDes.appendText("战力：" + param1 + "\n");
         txtDes.appendText("胜率：" + param2 + "\n");
         txtDes.appendText("连胜：" + param3 + "\n");
         txtDes.appendText("积分：" + param4 + "\n");
      }
      
      protected function addPaiweiIcon(param1:int) : void
      {
         var _loc2_:String = vo.pvpGarde.icon;
         var _loc3_:IconLoad = new IconLoad();
         _loc3_.load(_loc3_.getIconUrlByType("pvpMatch",_loc2_));
         _loc3_.x = 15;
         _loc3_.y = 100;
         this.addChild(_loc3_);
      }
      
      protected function createRoleLoad() : void
      {
         var _loc1_:int = 0;
         if(isInRoom)
         {
            roleDisplay = new RoleDisplay();
            roleDisplay.createRole(userVo);
            container.addChild(roleDisplay);
         }
         else
         {
            roleLoad = new RoleLoad();
            container.removeChildren();
            container.addChild(roleLoad);
            roleLoad.isCenter = true;
            _loc1_ = Unify.pvpCharId;
            this.loadRole(roleLoad,_loc1_);
         }
      }
      
      protected function loadRole(param1:RoleLoad, param2:int) : void
      {
         var _loc3_:int = Unify.getRoleIdChange(param2);
         if(param1)
         {
            param1.setIdAndName(_loc3_,"pvpRole");
         }
      }
      
      protected function createText() : void
      {
         if(isInRoom)
         {
            txtName = this.createTextField(134,95,145,27,"center",20);
            txtDes = TextManager.createTextMultiline(146,395,250,150,18);
         }
         else
         {
            txtName = this.createTextField(93,422,145,27,"center",20,16724736);
            txtDes = TextManager.createTextMultiline(99,452,250,150,18);
         }
         this.addChild(txtDes);
      }
      
      override public function dispose() : void
      {
         if(roleDisplay)
         {
            roleDisplay.dispose();
            roleDisplay = null;
         }
         super.dispose();
      }
   }
}

