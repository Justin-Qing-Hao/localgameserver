package modules.person
{
   import com.ywxgame.models.manager.PersonalShowManager;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.UserVO;
   import modules.BasicMediator;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PersonMediator extends BasicMediator
   {
      
      private var viewer:PersonModule;
      
      private var proxy:RequestProxy = new RequestProxy();
      
      private var uid:Number;
      
      private var index:int = 0;
      
      public function PersonMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         viewer = param2 as PersonModule;
         viewer.visible = false;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc2_:int = 0;
         var _loc5_:UserVO = param1.localData.userVo;
         if(_loc5_)
         {
            uid = _loc5_.playerId;
            viewer.param = {
               "uid":uid,
               "rid":_loc5_.rid,
               "index":0
            };
            setData(_loc5_);
         }
         else
         {
            uid = param1.localData.uid;
            _loc3_ = param1.localData.rid || "";
            index = param1.localData.index || 0;
            viewer.param = {
               "uid":uid,
               "rid":_loc3_,
               "index":index
            };
            if(Unify.uidIsMySelf(uid))
            {
               setData(UserModelManager.getIns().playerUserVo1);
            }
            else
            {
               _loc4_ = PersonalShowManager.getIns().getUser(uid,_loc3_,index);
               if(_loc4_ == null)
               {
                  _loc2_ = PersonalShowManager.getIns().getRemainTime();
                  if(_loc2_ == 0)
                  {
                     proxy.sendMessage("connector.roleHandler.getOfflineUserInfo",backFun,{
                        "uid":uid,
                        "rid":_loc3_,
                        "index":index
                     },alywaycall);
                  }
                  else
                  {
                     removeMySelf();
                     proxy.alert(0,Unify.tip(616,_loc2_));
                  }
               }
               else
               {
                  this.backFun(_loc4_,false);
               }
            }
         }
      }
      
      private function alywaycall(param1:Object) : void
      {
         if(param1.code == 500)
         {
            removeMySelf();
         }
      }
      
      private function backFun(param1:Object, param2:Boolean = true) : void
      {
         var _loc3_:Object = null;
         var _loc4_:UserVO = null;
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
            _loc4_ = UserModelManager.getIns().BuildUserVoByObject(_loc3_,1,_loc3_.uid,"role",1,_loc3_.name);
            setData(_loc4_);
         }
         else
         {
            viewer.alert(0,"暂无此人信息");
            removeMySelf();
         }
      }
      
      private function setFormation(param1:Object, param2:UserVO) : void
      {
      }
      
      private function setData(param1:Object) : void
      {
         param1.playerId = uid;
         viewer.visible = true;
         facade.sendNotification(Const.CMD_FASHION_SUIT,{"userVo":param1});
         viewer.setData(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("CMD_CODE_ERROR");
         nameList.push("CLOSE_PERSON_SHOW");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CMD_CODE_ERROR":
            case "CLOSE_PERSON_SHOW":
               break;
            default:
               return;
         }
         removeMySelf();
      }
      
      override public function onRemove() : void
      {
         proxy.onRemove();
         proxy = null;
         super.onRemove();
      }
   }
}

