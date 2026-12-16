package modules.utils
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   
   public class ResigninView extends BasicView
   {
      
      private var txt1:TextField;
      
      private var txt2:TextField;
      
      private var vo:Object;
      
      public var shopType:int = 0;
      
      public function ResigninView()
      {
         this.moduleName = "material";
         super();
      }
      
      override protected function initialization() : void
      {
         this.mainPanel = this.addMovieClip("reSignPanel");
         this.txt1 = this.createTextField(287,309,176,25,"center",18);
         this.txt2 = this.createTextField(477,309,176,25,"center",18);
         this.getBtn("btn_1").addEventListener("click",onClick);
         this.getBtn("btn_2").addEventListener("click",onClick);
         this.getBtn("btn_close").addEventListener("click",onClick);
         this.getBtn("btn_shop").addEventListener("click",onClick);
      }
      
      public function setData(param1:Object) : void
      {
         this.vo = param1;
         var _loc2_:String = param1.reSign_count + "张" + ItemVoManager.getIns().getPropName(Number(param1.reSign_subType));
         this.txt1.text = Unify.tip(589,_loc2_);
         this.txt2.text = Unify.tip(589,param1.signinPointTicket + "点券");
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget.name == "btn_1")
         {
            this.newDispatchEvent("event-click",1);
         }
         else if(param1.currentTarget.name == "btn_2")
         {
            againSure(0,ItemVoManager.getIns().getTipIdAndReplace(328,"num",String(vo.signinPointTicket))).backFunction = send;
         }
         else if(param1.currentTarget.name == "btn_shop")
         {
            Unify.sendNotification("CMD_CREATE_MODULE",shopType,"shop");
         }
         else
         {
            this.removeFromParent();
         }
      }
      
      protected function send() : void
      {
         this.newDispatchEvent("event-click",0);
      }
      
      public function showTip(param1:int) : void
      {
         this.createTitleText(278,404,377,"",param1);
      }
      
      public function hideShopBtn() : void
      {
         this.getBtn("btn_shop").visible = false;
      }
      
      public function get day() : int
      {
         return vo.id;
      }
      
      override public function dispose() : void
      {
         this.getBtn("btn_1").removeEventListener("click",onClick);
         this.getBtn("btn_2").removeEventListener("click",onClick);
         this.getBtn("btn_close").removeEventListener("click",onClick);
         this.getBtn("btn_shop").removeEventListener("click",onClick);
         super.dispose();
      }
   }
}

