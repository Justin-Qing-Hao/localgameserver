package modules.personalShow
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.manager.PersonalShowManager;
   import modules.BasicMediator;
   import modules.personalShow.model.PSDataManager;
   import modules.personalShow.model.PSProxy;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PersonalShowMediator extends BasicMediator
   {
      
      private var viewer:PersonalShowModule;
      
      private var proxy:PSProxy;
      
      private var uid:Number;
      
      public function PersonalShowMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PersonalShowModule;
         viewer.visible = false;
         viewer.newAddEventListener("change",onChange);
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         proxy.setHideList(param1.data);
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc3_:int = 0;
         uid = param1.localData.uid;
         var _loc4_:String = param1.localData.rid || "";
         var _loc2_:Number = Number(param1.localData.index || 0);
         viewer.uid = uid;
         viewer.index = _loc2_;
         var _loc5_:Object = PersonalShowManager.getIns().getUser(uid,_loc4_,_loc2_);
         if(_loc5_ == null)
         {
            _loc3_ = PersonalShowManager.getIns().getRemainTime();
            if(_loc3_ == 0)
            {
               proxy.sendMessage("connector.roleHandler.getOfflineUserInfo",backFun,{
                  "uid":uid,
                  "rid":_loc4_,
                  "index":_loc2_
               });
            }
            else
            {
               removeMySelf();
               proxy.alert(0,Unify.tip(616,_loc3_));
            }
         }
         else
         {
            this.backFun(_loc5_,false);
         }
      }
      
      private function backFun(param1:Object, param2:Boolean = true) : void
      {
         var _loc3_:Object = null;
         if(param2)
         {
            PersonalShowManager.getIns().push(param1);
            _loc3_ = param1.user;
         }
         else
         {
            _loc3_ = param1;
         }
         if(_loc3_)
         {
            setData(_loc3_);
         }
         else
         {
            viewer.alert(0,"暂无此人信息");
            removeMySelf();
         }
      }
      
      private function setData(param1:Object) : void
      {
         viewer.visible = true;
         uid = param1.uid;
         PSDataManager.getIns().initData(param1,initDataCom);
      }
      
      private function initDataCom() : void
      {
         viewer.initTabbar();
         viewer.updateCriticis();
         viewer.setUid(uid);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CMD_CODE_ERROR");
         nameList.push("UPDATE_CRITICIS");
         nameList.push("CLOSE_PERSON_SHOW");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CMD_CODE_ERROR":
            case "CLOSE_PERSON_SHOW":
               removeMySelf();
               break;
            case "UPDATE_CRITICIS":
               viewer.updateCriticis();
               proxy.playTextEffect(viewer.addText,510);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new PSProxy();
         facade.registerProxy(proxy);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Object = null;
         super.buttonHandler(param1);
         if(param1 == "btn_like")
         {
            TipsManager.getIns().removeTips();
            if(Unify.uidIsMySelf(uid) == false)
            {
               _loc2_ = EveryDaySetting.getIns().criticise.uids || {};
               if(_loc2_.hasOwnProperty(uid) == false)
               {
                  proxy.criticism({
                     "uid":uid,
                     "type":0
                  });
               }
               else
               {
                  proxy.alert(619);
               }
            }
            else
            {
               proxy.alert(0,"不能给自己点赞");
            }
         }
      }
      
      override public function removeMySelf() : void
      {
         super.removeMySelf();
         facade.sendNotification("CLOSE_ROLE_HEAD");
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PSProxy");
      }
   }
}

