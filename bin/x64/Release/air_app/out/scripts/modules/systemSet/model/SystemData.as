package modules.systemSet.model
{
   import com.wdcgame.frame.ApplicationFacade;
   import com.ywxgame.models.manager.SeverStoreManager;
   import models.vo.RequestVO;
   
   public class SystemData
   {
      
      private var so:Object = {"data":{}};
      
      public function SystemData()
      {
         super();
         so.data["vo"] = new SystemVo();
      }
      
      public function initData(param1:SystemVo) : void
      {
         so.data.vo = param1;
      }
      
      public function writeSo(param1:SystemVo) : void
      {
         so.data.vo = param1;
         sendMessage(param1);
      }
      
      private function sendMessage(param1:SystemVo) : void
      {
         var _loc2_:Object = {
            "key":SeverStoreManager.getIns().getSystemDataKey(),
            "value":param1
         };
         var _loc3_:RequestVO = new RequestVO("scene.userHandler.saveClientStore",_loc2_);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc3_);
      }
      
      public function readSo() : SystemVo
      {
         var _loc1_:SystemVo = new SystemVo();
         if(so.data.vo is SystemVo)
         {
            _loc1_ = so.data.vo as SystemVo;
         }
         else
         {
            _loc1_.buildFromObject(so.data.vo);
         }
         return _loc1_;
      }
      
      public function delSo() : void
      {
      }
   }
}

