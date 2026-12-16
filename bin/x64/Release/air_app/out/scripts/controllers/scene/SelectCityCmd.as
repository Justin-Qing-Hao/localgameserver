package controllers.scene
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.net.vo.AssetVO;
   import controllers.ModuleCommand;
   import flash.display.Sprite;
   import modules.battledialog.SelectCityView;
   import modules.battledialog.SelectCityViewMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SelectCityCmd extends ModuleCommand
   {
      
      public function SelectCityCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Vector.<AssetVO> = undefined;
         if(param1.getType() == "remove")
         {
            return;
         }
         _loc2_ = new <AssetVO>[ResourceManager.getIns().getAssetVO("selectCity")];
         facade.registerMediator(new SelectCityViewMediator(new SelectCityView(_loc2_,getTopLayer() as Sprite,0,0,param1.getType(),param1.getBody())));
      }
   }
}

