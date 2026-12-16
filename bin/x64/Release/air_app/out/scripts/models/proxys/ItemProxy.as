package models.proxys
{
   import com.wdcgame.engine.model.proxy.BaseConfigProxy;
   import com.ywxgame.utils.StringFilter;
   import flash.utils.Dictionary;
   import models.managers.ModelManager;
   import models.vo.module.ItemVoManager;
   
   public class ItemProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "ItemProxy";
      
      public function ItemProxy(param1:Dictionary)
      {
         super();
         ItemVoManager.getIns().initJson(param1,ModelManager.getIns().cgVer);
         StringFilter.initChatfilter(param1.filter_chat);
      }
   }
}

