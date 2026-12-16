package modules.garden
{
   import com.greensock.TweenMax;
   import com.greensock.easing.Back;
   import com.greensock.easing.Quart;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.geom.Point;
   import flash.text.TextField;
   import modules.BasicModule;
   import modules.abc.RoleHeadView;
   import modules.garden.model.GardenProxy;
   import modules.garden.view.item.ProtectPanel;
   import modules.utils.TimeTextManager;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import modules.utils.time.TimeText;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class GardenModule extends BasicModule
   {
      
      private var roleHeadView:RoleHeadView;
      
      private var hisTitle:MovieClip;
      
      private var txtName:TextField;
      
      private var txtTime:TimeText;
      
      private var timeKey:String = "setRefreshTime";
      
      private var btnRefresh:SimpleButton;
      
      private var energyPanel:ProtectPanel;
      
      private var tipEvent:TipEvent;
      
      private var changeFriend:ChangeFriend;
      
      public function GardenModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         setHeadData();
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addDisplayEvent("btn_help",337);
         tipEvent.addDisplayEvent("waterBg",346);
         tipEvent.addDisplayEvent("fertilizerBg",345);
         btnRefresh = mainPanel["btn_refresh"];
         hisTitle = mainPanel["hisTitle"];
         changeFriend = new ChangeFriend(hisTitle);
         changeFriend.newAddEventListener("change",onChangeFriend);
         txtName = createTextField(12,20,131,25,"center",18,0);
         hisTitle.addChild(txtName);
         txtTime = TimeTextManager.getIns().createTimeText(timeKey,10,16777215,16,"center");
         txtTime.timeOverFun = timeOverFun;
         this.addChild(txtTime.text);
         txtTime.text.x = btnRefresh.x + btnRefresh.width / 2;
         txtTime.text.y = btnRefresh.y + btnRefresh.height;
         energyPanel = new ProtectPanel(this.moduleName);
      }
      
      protected function onChangeFriend(param1:MoonEvent) : void
      {
         this.addCover(2);
         this.newDispatchEvent("change",param1.data);
      }
      
      public function setHeadData() : void
      {
         if(roleHeadView)
         {
            roleHeadView.newRemoveEventListener("change",onChange);
            roleHeadView.removeFromParent(true);
            roleHeadView = null;
         }
         roleHeadView = new RoleHeadView(new Point(2,3),new Point(2,93));
         roleHeadView.removeEventTabbar();
         addHeadEvent(roleHeadView.P1);
         addHeadEvent(roleHeadView.P2);
         addChild(roleHeadView);
      }
      
      private function addHeadEvent(param1:McButton) : void
      {
         if(param1)
         {
            param1.addEvent();
            param1.isButtonModel = true;
            param1.newAddEventListener("event-up",onChange);
         }
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         this.newDispatchEvent("event-click",int(_loc2_.name),"OPEN_BAG");
      }
      
      public function showHide(param1:Boolean) : void
      {
         if(roleHeadView)
         {
            roleHeadView.visible = param1;
         }
      }
      
      public function setTitle() : void
      {
         var btnReturn:DisplayObject = mainPanel["btn_return"];
         var y1:int = isMyGarden ? 900 : 397;
         var y2:int = isMyGarden ? -200 : 11;
         if(y1 == hisTitle.y)
         {
            TweenMax.to(hisTitle,0.5,{
               "x":-200,
               "ease":Quart.easeIn
            });
            TweenMax.to(hisTitle,0.5,{
               "delay":0.5,
               "x":12,
               "ease":Quart.easeOut
            });
         }
         else
         {
            TweenMax.to(hisTitle,1,{
               "y":y1,
               "ease":Back.easeInOut
            });
            TweenMax.to(btnReturn,1,{
               "y":y2,
               "ease":Back.easeInOut
            });
         }
         this.addCover(1);
         if(hisTitle.visible)
         {
            TweenMax.delayedCall(0.5,(function():*
            {
               var delay:Function;
               return delay = function():void
               {
                  txtName.text = Unify.getSimpleString(GardenProxy.gardenSeverVo.userdata.name);
                  changeFriend.setUserData(GardenProxy.gardenSeverVo.userdata);
               };
            })());
            tipEvent.updateTip("hisTitle",GardenProxy.gardenSeverVo.userdata.name + "的药园");
         }
         this.updateEnergy();
      }
      
      private function updateEnergy() : void
      {
         var _loc1_:Number = GardenProxy.gardenSeverVo.remainEnergyTime;
         if(_loc1_ > 0)
         {
            this.addChild(energyPanel);
            energyPanel.energy = !isMyGarden;
            energyPanel.setTime(_loc1_);
            this.addTop();
         }
         else
         {
            energyPanel.removeFromParent();
         }
      }
      
      private function addTop() : void
      {
         this.addChild(mainPanel["btn_help"]);
         this.addChild(mainPanel["hisTitle"]);
         this.addChild(mainPanel["btn_close"]);
      }
      
      public function setRefreshTime() : void
      {
         txtTime.setTime();
         buttonIsGray(btnRefresh,true);
      }
      
      public function get isMyGarden() : Boolean
      {
         return GardenProxy.gardenSeverVo.isMyGarden;
      }
      
      private function timeOverFun() : void
      {
         buttonIsGray(btnRefresh,false);
      }
      
      public function setListData(param1:Object) : void
      {
         changeFriend.setListData(param1);
      }
      
      override public function dispose() : void
      {
         if(tipEvent)
         {
            tipEvent.dispose();
            tipEvent = null;
            TimeTextManager.getIns().removeTimeText(timeKey);
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import modules.basic.BasicView;

class ChangeFriend extends BasicView
{
   
   private var datas:Array;
   
   private var index:int = 0;
   
   private var total:int = 0;
   
   private var btn1:SimpleButton;
   
   private var btn2:SimpleButton;
   
   public function ChangeFriend(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      btn1 = this.getBtn("btn1");
      btn2 = this.getBtn("btn2");
      this.addBtnEventByName("btn1");
      this.addBtnEventByName("btn2");
   }
   
   public function setListData(param1:Object) : void
   {
      datas = param1.data as Array;
      total = datas.length - 1;
   }
   
   public function setUserData(param1:*) : void
   {
      var _loc2_:int = 0;
      if(datas)
      {
         _loc2_ = 0;
         while(_loc2_ < datas.length)
         {
            if(datas[_loc2_].uid == param1.uid)
            {
               index = _loc2_;
               break;
            }
            _loc2_++;
         }
         this.updateBtn();
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      if(param1.currentTarget == btn1)
      {
         index = Number(index) - 1;
      }
      else
      {
         index = Number(index) + 1;
      }
      this.updateBtn();
      var _loc2_:Number = Number(datas[index].uid);
      this.newDispatchEvent("change",{"uid":_loc2_});
   }
   
   protected function updateBtn() : void
   {
      this.buttonIsGray(btn1,false);
      this.buttonIsGray(btn2,false);
      if(index <= 0)
      {
         index = 0;
         this.buttonIsGray(btn1,true);
      }
      else if(index >= total)
      {
         index = total;
         this.buttonIsGray(btn2,true);
      }
   }
}
