package modules.arena.controller
{
   import controllers.ModuleCommand;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SelectPlayerCmd extends ModuleCommand
   {
      
      private var data:Object;
      
      public function SelectPlayerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:View = new View("arena");
         addChild(_loc2_);
         data = param1.getBody();
         _loc2_.setData(param1.getType());
         _loc2_.newAddEventListener("event-click",onClick);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:int = int(param1.data);
         if(data.param.hasOwnProperty("myIndex"))
         {
            data.param.myIndex = _loc2_;
         }
         else
         {
            data.param.index = _loc2_;
         }
         data.backFun(data.param);
      }
   }
}

import com.ywxgame.models.manager.FightPowerManager;
import flash.display.DisplayObjectContainer;
import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.utils.CreateComponent;
import modules.utils.RoleLoad;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class View extends BasicView
{
   
   private var mcBtn1:McButton;
   
   private var mcBtn2:McButton;
   
   public function View(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("selectPanel");
      mcBtn1 = createMcButton("p1");
      mcBtn2 = createMcButton("p2");
      getRoleHead(mainPanel.p1.head,UserModelManager.getIns().playerUserVo1.charId);
      getRoleHead(mainPanel.p2.head,UserModelManager.getIns().playerUserVo2.charId);
      getBtn("btnClose").addEventListener("click",onClick);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:int = 0;
      var _loc3_:MovieClip = mainPanel["title"];
      var _loc4_:TextField = createTextField(395,224,152,25,"center",18);
      if(param1 == "ARENA_APPLY_MEDIATOR")
      {
         _loc3_.gotoAndStop(1);
         _loc2_ = 280;
      }
      else
      {
         _loc3_.gotoAndStop(2);
         _loc2_ = 281;
      }
      _loc4_.text = ItemVoManager.getIns().getTipsContentById(_loc2_);
      requestFight();
   }
   
   protected function requestFight() : void
   {
      FightPowerManager.getIns().getFightPower(updateFight);
   }
   
   protected function updateFight(param1:Object = null) : void
   {
      createTextField(333,360,116,25,"left",18).text = "战力: " + param1.p1;
      createTextField(497,360,116,25,"left",18).text = "战力: " + param1.p2;
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      close();
   }
   
   private function close() : void
   {
      this.removeFromParent(true);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:int = 0;
      if(param1.currentTarget == mcBtn2)
      {
         _loc2_ = 1;
      }
      this.newDispatchEvent("event-click",_loc2_);
      close();
   }
   
   public function getRoleHead(param1:DisplayObjectContainer, param2:int) : RoleLoad
   {
      return CreateComponent.getRoleHead(param1,param2);
   }
   
   override public function dispose() : void
   {
      if(mainPanel)
      {
         getBtn("btnClose").removeEventListener("click",onClick);
      }
   }
}
