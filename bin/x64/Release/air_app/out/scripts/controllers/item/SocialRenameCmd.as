package controllers.item
{
   import com.ywxgame.controller.BasicUICommand;
   import com.ywxgame.models.manager.EveryDaySetting;
   import models.proxys.RequestProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SocialRenameCmd extends BasicUICommand
   {
      
      private var proxy:RequestProxy;
      
      private var target:Object;
      
      private var view:ViewPanel;
      
      public function SocialRenameCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_SOCIAL_RENAME";
         target = param1.getBody();
         view = new ViewPanel();
         this.addChild(view);
         view.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy = new RequestProxy();
         var _loc2_:Object = param1.data;
         _loc2_.targetUid = target.uid;
         proxy.sendMessage("scene.socialHandler.setBackupName",callBack,_loc2_);
      }
      
      protected function callBack(param1:Object) : void
      {
         EveryDaySetting.getIns().initData(param1);
         proxy.updateSaveData(param1);
         proxy.alert(0,"改名成功");
         facade.sendNotification("UPDATE_SOCIAL_RENAME",param1.user);
      }
   }
}

import com.ywxgame.models.manager.EveryDaySetting;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.configs.CommonConfig;
import modules.basic.BasicView;
import modules.utils.MaterialManager;

class ViewPanel extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtCount:TextField;
   
   public function ViewPanel()
   {
      super();
      this.mainPanel = MaterialManager.getIns().getMovieClip("renamePanel");
      this.addChild(this.mainPanel);
      this.addBtnEventAll();
      this.initText();
   }
   
   protected function initText() : void
   {
      this.createTitleText(305,204,329,"请输入该好友备注昵称（不超过6个字）");
      txtName = this.createInputTextField(359,239,222,25,"none",18,16777215);
      txtName.maxChars = 6;
      this.createTitleText(396,284,155,"消耗：" + CommonConfig.friendRenameSpirit + "灵魂");
      txtCount = this.createTextField(365,320,201,23,"center",16,15353863);
      txtCount.text = "今日剩余昵称备注次数：" + (CommonConfig.friendRenameDayNum - EveryDaySetting.getIns().renameFriend);
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget.name == "btnSure")
      {
         if(txtName.text == "")
         {
            alert(0,"未输入备注");
            return;
         }
         this.newDispatchEvent("event-click",{"name":txtName.text});
      }
      this.removeFromParent(true);
   }
}
