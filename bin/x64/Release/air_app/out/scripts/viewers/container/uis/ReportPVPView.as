package viewers.container.uis
{
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.AssetManager;
   import com.wdcgame.wui.components.Component;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import viewers.component.SimpleRadio;
   import viewers.component.SimpleRaidoGroup;
   
   public class ReportPVPView extends Component
   {
      
      public static var HasReport:Boolean;
      
      private var data:Object;
      
      private var _otherUid:String;
      
      private var group:SimpleRaidoGroup;
      
      private var _canClick:Boolean;
      
      private var callBack:Function;
      
      private var callBackParam:Object;
      
      public function ReportPVPView(param1:Object, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0, param5:Function = null)
      {
         this.data = param1;
         this.callBack = param5;
         super(param2,param3,param4);
      }
      
      override protected function init() : void
      {
         var _loc1_:Object = null;
         super.init();
         var _loc5_:Class = AssetManager.getIns().getClass(ResourceManager.getIns().getAssetURLByName("qc"),"mc_report");
         var _loc2_:MovieClip = new _loc5_();
         this.addChild(_loc2_);
         if(this.data && this.data.pk)
         {
            _loc1_ = this.data.pk.other;
         }
         else if(this.data && this.data.pvp)
         {
            _loc1_ = this.data.pvp.other;
         }
         else if(this.data && this.data.pvp2)
         {
            _loc1_ = this.data.pvp2.other;
            Unify.log("pvp2.other=");
            Unify.log(_loc1_);
         }
         else
         {
            _loc1_ = {
               "name":"test",
               "uid":"test"
            };
         }
         callBackParam = _loc1_;
         var _loc11_:String = "";
         _loc11_ = TipsManager.common("你举报");
         var _loc4_:String = _loc1_.name;
         _otherUid = _loc1_.uid;
         if(_loc4_.length > 6)
         {
            _loc4_ = _loc4_.slice(0,6) + "...";
         }
         _loc11_ += TipsManager.selectColor(_loc4_ + "","#ed5400");
         _loc11_ = _loc11_ + TipsManager.selectColor("(UID:" + _otherUid + ")","#ed5400");
         var _loc3_:TextField = createTextField(300,230,334,"center",20);
         _loc3_.htmlText = _loc11_;
         this.addChild(_loc3_);
         var _loc8_:Class = AssetManager.getIns().getClass(ResourceManager.getIns().getAssetURLByName("qc"),"radion_normal");
         var _loc10_:Class = AssetManager.getIns().getClass(ResourceManager.getIns().getAssetURLByName("qc"),"radio_select");
         var _loc9_:Array = [];
         var _loc7_:SimpleRadio = new SimpleRadio(new _loc8_(),new _loc10_(),this,347,292);
         var _loc6_:SimpleRadio = new SimpleRadio(new _loc8_(),new _loc10_(),this,481,292);
         _loc9_.push(_loc7_,_loc6_);
         group = new SimpleRaidoGroup(_loc9_);
         _loc2_.btn_cancle.addEventListener("click",onbtn_cancleClick);
         _loc2_.btn_ok.addEventListener("click",onbtn_okClick);
         _canClick = true;
      }
      
      private function onbtn_cancleClick(param1:MouseEvent) : void
      {
         if(!_canClick)
         {
            return;
         }
         _canClick = false;
         this.Destroy();
      }
      
      private function onbtn_okClick(param1:MouseEvent) : void
      {
         if(!_canClick)
         {
            return;
         }
         _canClick = false;
         var _loc2_:RequestVO = new RequestVO("scene.recordHandler.reportCheat",{
            "uid":_otherUid,
            "type":group.selectedIndex
         },onBack,onAlwayBack);
         ApplicationFacade.getInstance().sendNotification("cmdRequestServer",_loc2_);
         this.Destroy();
      }
      
      private function onBack(param1:Object) : void
      {
      }
      
      private function onAlwayBack(param1:Object) : void
      {
         _canClick = true;
         if(param1.hasOwnProperty("code") && param1.code == 200)
         {
            CreateComponent.createAutoWarnBar("举报成功");
            ReportPVPView.HasReport = true;
            if(Boolean(this.callBack))
            {
               this.callBack(callBackParam);
            }
         }
         else
         {
            CreateComponent.createAutoWarnBar("发送失败");
         }
         onbtn_cancleClick(null);
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14) : TextField
      {
         var _loc6_:TextField = new TextField();
         _loc6_.selectable = false;
         _loc6_.mouseEnabled = false;
         _loc6_.autoSize = param4;
         _loc6_.x = param1;
         _loc6_.y = param2;
         _loc6_.width = param3;
         var _loc7_:TextFormat = new TextFormat();
         _loc6_.embedFonts = true;
         _loc7_.font = TextManager.fonts[TextManager.fontName];
         _loc7_.size = param5;
         _loc6_.defaultTextFormat = _loc7_;
         return _loc6_;
      }
   }
}

