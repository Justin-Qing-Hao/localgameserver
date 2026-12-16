package modules.rechargeThank.view
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.text.TextField;
   import modules.basic.BasicView;
   
   public class RTCosRetView extends BasicView
   {
      
      private var txtTicket:TextField;
      
      private var txtBaoquan:TextField;
      
      public function RTCosRetView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("costReturnPanel");
         super.render();
         txtTicket = this.createTextField(405,275,167,28,"center",20);
         txtBaoquan = this.createTextField(405,337,167,28,"center",20);
         this.update();
      }
      
      private function update() : void
      {
         txtTicket.text = "已消费点券：" + RechargeManager.getIns().consumeTicket;
         txtBaoquan.text = "已获得宝券：" + RechargeManager.getIns().exchangeTicket;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

