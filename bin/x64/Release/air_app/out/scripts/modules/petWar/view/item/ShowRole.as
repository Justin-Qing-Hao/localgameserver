package modules.petWar.view.item
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.FightPowerManager;
   import com.ywxgame.models.manager.PvpMatchManager;
   import com.ywxgame.models.vo.PvpSeasonVo;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.petWar.model.PetWarProxy;
   import modules.utils.IconLoad;
   import modules.utils.RoleDisplay;
   import modules.utils.RoleLoad;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class ShowRole extends BasicView
   {
      
      protected var txtDes:TextField;
      
      protected var txtDay:TextField;
      
      protected var txtName:TextField;
      
      protected var container:MovieClip;
      
      protected var vo:PvpSeasonVo;
      
      protected var roleLoad:RoleLoad;
      
      protected var roleDisplay:RoleDisplay;
      
      public function ShowRole(param1:MovieClip)
      {
         this.container = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         this.createText();
         this.createRoleLoad();
         this.vo = PvpMatchManager.getIns().pvpPetVo;
         FightPowerManager.getIns().getFightPower(setMyInfo);
         this.addPaiweiIcon(vo.level);
         this.setNoMouseEvent(this);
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
         txtDes.text = txtDay.text = "";
         txtDes.appendText("胜率：" + param2 + "\n");
         txtDes.appendText("连胜：" + param3 + "\n");
         txtDes.appendText("积分：" + param4 + "\n");
         var _loc5_:String = EveryDaySetting.getIns().addPetPvpM + "/" + PetWarProxy.help.petBattleMoneyDayNum;
         txtDay.appendText("今日乱斗币上限：" + _loc5_ + "\n");
      }
      
      protected function addPaiweiIcon(param1:int) : void
      {
         var _loc2_:String = vo.pvpGarde.petIcon;
         var _loc3_:IconLoad = new IconLoad();
         _loc3_.load(_loc3_.getIconUrlByType("pvpMatch",_loc2_));
         _loc3_.x = 15;
         _loc3_.y = 100;
         this.addChild(_loc3_);
      }
      
      protected function createRoleLoad() : void
      {
         roleLoad = new RoleLoad();
         container.removeChildren();
         container.addChild(roleLoad);
         roleLoad.isCenter = true;
         var _loc1_:int = Unify.pvpCharId;
         this.loadRole(roleLoad,_loc1_);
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
         txtName = this.createTextField(127,393,145,27,"center",20);
         txtDay = this.createTextField(100,500,195,27,"center",16);
         txtDes = TextManager.createTextMultiline(132,424,250,150,18);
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

