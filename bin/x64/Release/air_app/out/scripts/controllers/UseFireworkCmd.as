package controllers
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.net.AssetsURL;
   import com.wdcgame.utils.SimpleTextLog;
   import models.GameData;
   import models.vo.GameDataSystemData;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UseFireworkCmd extends SimpleCommand
   {
      
      public function UseFireworkCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:PropVo = null;
         var _loc4_:ResourceVO = null;
         var _loc8_:String = null;
         var _loc7_:Number = NaN;
         var _loc6_:Number = NaN;
         if(GameData.playerIsInTown)
         {
            _loc3_ = int(param1.getBody().itemId);
            _loc2_ = int(param1.getBody().uid || 0);
            if(_loc2_ != GameData.uid && GameDataSystemData.systemData.readSo().hideFireWorks == 1)
            {
               SimpleTextLog.getIns().log2("你隐藏了其它人的烟花");
               return;
            }
            _loc5_ = ItemVoManager.getIns().getPropVoById(_loc3_);
            _loc4_ = ResourceManager.getIns().getResourceByID(_loc5_.resourceId);
            _loc8_ = AssetsURL.getAssetsUrl(_loc4_.battle);
            _loc7_ = 200 + Math.random() * 500;
            _loc6_ = 200 + Math.random() * 200;
            facade.sendNotification("playAnimation",{
               "url":_loc8_,
               "className":"eff",
               "x":_loc7_,
               "y":_loc6_
            });
         }
      }
   }
}

