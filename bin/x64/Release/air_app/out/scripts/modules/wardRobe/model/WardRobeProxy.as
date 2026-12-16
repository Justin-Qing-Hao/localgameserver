package modules.wardRobe.model
{
   import com.ywxgame.models.manager.WardRobeManager;
   import controllers.ClickRoleHead;
   import models.proxys.RequestProxy;
   import models.vo.module.WardRobeVo;
   import modules.utils.Unify;
   
   public class WardRobeProxy extends RequestProxy
   {
      
      public static const NAME:String = "WardRobeProxy";
      
      public function WardRobeProxy(param1:String = null, param2:Object = null)
      {
         super("WardRobeProxy",param2);
      }
      
      public function active(param1:Object) : void
      {
         sendMessage("scene.equipHandler.activeWardRobe",activeBack,param1);
      }
      
      private function activeBack(param1:Object) : void
      {
         alert(0,"激活成功");
         WardRobeManager.getIns().initData(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_ACTIVE_BAG");
      }
      
      public function putOn(param1:Object) : void
      {
         sendMessage("scene.characterHandler.putOnEquip",putOnBack,param1);
      }
      
      private function putOnBack(param1:Object) : void
      {
         param1["type"] = 1;
         facade.sendNotification("CMD_UPDATE_USER",param1);
      }
      
      public function takeOff(param1:Object) : void
      {
         sendMessage("scene.characterHandler.takeOffEquip",takeOffBack,param1);
      }
      
      private function takeOffBack(param1:Object) : void
      {
         param1["type"] = -1;
         facade.sendNotification("CMD_UPDATE_USER",param1);
      }
      
      public function seekItem(param1:String) : Array
      {
         var _loc7_:int = 0;
         var _loc6_:WardRobeVo = null;
         var _loc2_:RegExp = null;
         var _loc4_:Array = null;
         var _loc3_:Array = [];
         var _loc5_:Array = Unify.vos("WardRobe");
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc6_ = _loc5_[_loc7_];
            _loc2_ = new RegExp(param1,"g");
            _loc4_ = _loc6_.name.match(_loc2_);
            if(_loc4_.length > 0)
            {
               if(_loc6_.roleConditions === 0 || Unify.checkRole(_loc6_.roleConditions,ClickRoleHead.userVo))
               {
                  _loc3_.push(_loc6_);
               }
            }
            _loc7_++;
         }
         return _loc3_;
      }
   }
}

