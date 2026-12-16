package com.ywxgame.controller
{
   import com.ywxgame.models.manager.PersonalShowManager;
   import models.managers.CommandModelManager;
   import models.proxys.RequestProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PersonAndShowCmd extends BasicCommand
   {
      
      private var data:Object;
      
      private var moduleName:String;
      
      public function PersonAndShowCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:int = 0;
         var _loc6_:RequestProxy = null;
         "CMD_PERSON_SHOW";
         data = param1.getBody();
         moduleName = param1.getType();
         var _loc2_:Number = Number(data.uid);
         var _loc5_:String = data.rid || "";
         var _loc3_:Number = Number(data.index || 0);
         Unify.log("uid:" + _loc2_ + ",rid:" + _loc5_ + ",index:" + _loc3_);
         var _loc7_:Object = PersonalShowManager.getIns().getUser(_loc2_,_loc5_,_loc3_);
         if(_loc7_)
         {
            this.checkOpenModule();
         }
         else
         {
            _loc4_ = PersonalShowManager.getIns().getRemainTime();
            if(_loc4_ != 0)
            {
               alert(0,Unify.tip(616,_loc4_));
               return;
            }
            _loc6_ = new RequestProxy();
            _loc6_.sendMessage("connector.roleHandler.getOfflineUserInfo",callBack,{
               "uid":_loc2_,
               "rid":_loc5_,
               "index":_loc3_
            });
            CreateComponent.addLoadAnimation();
         }
      }
      
      private function callBack(param1:Object) : void
      {
         PersonalShowManager.getIns().push(param1);
         this.checkOpenModule();
      }
      
      private function checkOpenModule() : void
      {
         CreateComponent.removeLoadAnimation();
         var _loc1_:Object = PersonalShowManager.getIns().getUser(data.uid,data.rid || "",data.index || 0);
         if(moduleName == "personalShow")
         {
            if(_loc1_ && _loc1_.hideList)
            {
               if(_loc1_.hideList.length == PersonalShowManager.getIns().personShowCount)
               {
                  this.alert(0,"该玩家设置个人展览不对外开放");
                  CommandModelManager.resume();
                  return;
               }
            }
         }
         openModule(moduleName,data);
      }
   }
}

