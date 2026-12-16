package modules.aprilfool
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.AprilFoolVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import modules.abc.TextAttrManager;
   import org.moon.TextManager;
   
   public class AprilfoolModule extends BasicModule
   {
      
      private var vo:AprilFoolVo;
      
      private var pos:Object;
      
      private var txtItem:TextField;
      
      private var txtTitle:TextField;
      
      private var txtTips:TextField;
      
      private var txtTime:TextField;
      
      private var txtTalk:TextField;
      
      private var index:int = 0;
      
      private var mcTalk:MovieClip;
      
      private var txtTip:TextAttrManager;
      
      private var icons:Array = [];
      
      public function AprilfoolModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         mcTalk = mainPanel["mcTalk"];
         txtTitle = TextManager.createTextMultiline(278,169,388,90,16,0,false,0,6);
         txtTalk = TextManager.createTextMultiline(21,15,356,50,16,6233605,false,0,8);
         txtTime = TextManager.createTextMultiline(706,542,200,25,18,6233605,false,0,8);
         this.addChild(txtTitle);
         this.addChild(txtTime);
         txtItem = createTextField(444,450,42,30,"center",22);
         txtTitle.text = ItemVoManager.getIns().getTipsContentById(360);
         txtTime.text = ItemVoManager.getIns().getTipsContentById(361);
         this.updateItem();
         this.addChild(mcTalk);
         mcTalk.addChild(txtTalk);
         mcTalk.visible = false;
         txtTip = new TextAttrManager(this);
         txtTip.createRect(415,446,28,362,34);
         mainPanel.addEventListener("mouseDown",onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         mcTalk.visible = false;
      }
      
      private function updateBtn() : void
      {
         var _loc2_:int = 0;
         var _loc1_:DisplayObject = null;
         index = 0;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            getBtn("btn_" + _loc2_).visible = true;
            if(_loc2_ < icons.length)
            {
               this.removeChild(icons[_loc2_]);
            }
            _loc2_++;
         }
         icons.length = 0;
         for(var _loc3_:String in pos)
         {
            _loc1_ = getBtn("btn_" + _loc3_);
            _loc1_.visible = false;
            icons.push(addMovieClip("icon",_loc1_.x + 4,_loc1_.y));
         }
         getBtn("btn_reset").visible = icons.length > 0;
         getBtn("btn_add").x = getBtn("btn_get").x;
         getBtn("btn_add").visible = false;
         getBtn("btn_get").visible = true;
         if(EveryDaySetting.getIns().welfare.hasOwnProperty("1"))
         {
            getBtn("btn_add").visible = true;
            getBtn("btn_get").visible = false;
         }
      }
      
      public function updateInfo(param1:Object) : void
      {
         vo = ItemVoManager.getIns().getConfigVoById(param1.aprilFool.id,"AprilFool") as AprilFoolVo;
         pos = param1.aprilFool.pos;
         updateBtn();
      }
      
      public function updateReward(param1:Object) : void
      {
         pos = param1.aprilFool.pos;
         updateItem();
      }
      
      public function talk() : void
      {
         var _loc1_:Array = vo.text.split(";");
         txtTalk.text = _loc1_[index];
         index = index + 1;
         mcTalk.visible = true;
         if(_loc1_.length == index)
         {
            index = 0;
            mcTalk.gotoAndStop(3);
         }
         else if(index % 2 == 0)
         {
            mcTalk.gotoAndStop(2);
         }
         else
         {
            mcTalk.gotoAndStop(1);
         }
      }
      
      public function buy() : void
      {
         fastBuyItem({
            "itemId":101022008,
            "backFun":backBuy
         });
      }
      
      private function backBuy() : void
      {
         alert(0,"购买成功");
         updateItem();
      }
      
      public function updateItem() : void
      {
         txtItem.text = "" + BagModelManager.getIns().getUseItemNumById(101022008);
         this.updateBtn();
      }
      
      override public function dispose() : void
      {
         if(txtTip)
         {
            txtTip.dispose();
            txtTip = null;
            mainPanel.removeEventListener("mouseDown",onClick);
         }
         super.dispose();
      }
   }
}

