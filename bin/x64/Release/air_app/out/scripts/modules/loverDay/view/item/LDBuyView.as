package modules.loverDay.view.item
{
   import com.ywxgame.models.manager.LoverDayManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class LDBuyView extends BasicView
   {
      
      private var mcNumberBar:McNumberBar;
      
      private var txtAll:TextField;
      
      private var count:int;
      
      private var ticket:int;
      
      public function LDBuyView(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("buyCodyPanel");
         super.render();
         txtAll = this.createTextField(402,305,125,22,"center",18);
         this.addEvent("btn_close");
         this.addEvent("btnBuy");
         this.createProp();
         this.createMcNumberBar();
      }
      
      private function createProp() : void
      {
         var _loc3_:ItemVo = new ItemVo(101000023,0);
         var _loc1_:int = LoverDayManager.getIns().helpVo.loveCodeTicket;
         var _loc2_:String = _loc3_.configVo.name;
         this.createTitleText(428,224,160,_loc2_,0,"left",16,0);
         this.createTitleText(428,247,160,"点券：" + _loc1_,0,"left",16);
         propMessage = this.createPropBodyMessage(363,230);
         propMessage.propBodys[0].addPropByItemVo(_loc3_);
         this.addPropBodyEvent(propMessage);
      }
      
      private function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         var _loc2_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         var _loc1_:MovieClip = mainPanel["numMc"];
         _loc1_.addChild(_loc2_);
         _loc2_.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar.addTextItem(_loc2_);
         mcNumberBar.newAddEventListener("change",onPageHandler);
         this.reset();
      }
      
      public function reset() : void
      {
         if(mcNumberBar)
         {
            mcNumberBar.reset();
            countTicket();
            txtAll.text = "总价：" + ticket + "点券";
         }
      }
      
      private function countTicket() : void
      {
         count = mcNumberBar.currentPage;
         ticket = LoverDayManager.getIns().helpVo.loveCodeTicket * count;
      }
      
      private function onPageHandler(param1:MoonEvent) : void
      {
         this.countTicket();
         txtAll.text = "总价：" + ticket + "点券";
      }
      
      private function addEvent(param1:String) : void
      {
         this.getBtn(param1).addEventListener("click",onClick);
      }
      
      private function removeEvent(param1:String) : void
      {
         this.getBtn(param1).addEventListener("click",onClick);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         var btn:SimpleButton = event.currentTarget as SimpleButton;
         switch(btn.name)
         {
            case "btn_close":
               break;
            case "btnBuy":
               againSure(0,Unify.tip(764,[ticket,count])).backFunction = function():void
               {
                  newDispatchEvent("add",{"count":count});
               };
         }
         this.removeFromParent();
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            if(_loc2_.prop.propType == 1000)
            {
               TipsManager.getIns().showSimple("爱心码",_loc2_);
            }
         }
      }
   }
}

