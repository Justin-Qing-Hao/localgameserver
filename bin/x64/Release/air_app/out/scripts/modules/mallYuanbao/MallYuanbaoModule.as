package modules.mallYuanbao
{
   import com.wdcgame.frame.ApplicationFacade;
   import localfix.MallCatalog;
   import modules.mall.MallModule;
   import modules.mall.model.MallProxy;
   import modules.utils.Unify;
   
   public class MallYuanbaoModule extends MallModule
   {
      
      public function MallYuanbaoModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         super.render();
      }
      
      override protected function initView() : void
      {
         txtMoney = createTextField(87,533,180,25,"left",18,16777062);
         updateMoney();
         var names:Array = ["btn_tj","btn_dj","btn_sz","btn_cw"];
         tabbar = getMcTabBar(names);
         var proxy:MallProxy = ApplicationFacade.getInstance().retrieveProxy("MallProxy") as MallProxy;
         var selected:int = 1;
         if(proxy != null)
         {
            if(proxy.getMallData("btn_dj").length == 0)
            {
               selected = 0;
               var i:int = 0;
               while(i < names.length)
               {
                  if(proxy.getMallData(names[i]).length > 0)
                  {
                     selected = i;
                     break;
                  }
                  i++;
               }
            }
         }
         tabbar.tabbarIndex = selected;
         MallCatalog.installYuanbaoSearch(this);
      }
      
      override public function updateMoney() : void
      {
         txtMoney.text = "元宝：" + Unify.yuanbao;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

