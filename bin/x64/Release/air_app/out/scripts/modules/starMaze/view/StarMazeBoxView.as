package modules.starMaze.view
{
   import flash.display.MovieClip;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TipsManager;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import xingdou.MazeDungeonManager;
   
   public class StarMazeBoxView extends BasicView
   {
      
      protected var data:Object;
      
      protected var selectLight:MovieClip;
      
      public function StarMazeBoxView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("boxPanel");
         super.render();
         this.createTitleText(266,226,411,"请从以下幻境秘宝中选择一个作为奖励（点击领取）");
         this.propMessage = this.createPropBodyMessage(314,268,3,3,50);
         this.selectLight = MaterialManager.getIns().getMovieClip("selectLight");
         this.setNoMouseEvent(this.selectLight);
         this.selectLight.stop();
         this.update();
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
         this.update();
      }
      
      protected function update() : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:ItemVo = null;
         if(this.data && this.propMessage)
         {
            removeLight();
            this.removePropBodyAll(propMessage);
            _loc3_ = this.data.rewardList;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc2_ = _loc3_[_loc4_];
               _loc1_ = new ItemVo(_loc2_.subType,0);
               propMessage.propBodys[_loc4_].addPropByItemVo(_loc1_);
               _loc4_++;
            }
            this.addPropBodyEvent(propMessage);
         }
      }
      
      override protected function addPropBodyEvent(param1:PropMessage) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(param1.propBodys.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            if(param1.propBodys[_loc3_].prop)
            {
               param1.propBodys[_loc3_].addEvent();
               param1.propBodys[_loc3_].newAddEventListener("click",onMousePropHandler);
               param1.propBodys[_loc3_].newAddEventListener("mouseOut",onMousePropHandler);
               param1.propBodys[_loc3_].newAddEventListener("mouseOver",onMousePropHandler);
            }
            _loc3_++;
         }
      }
      
      override protected function removePBEvent(param1:PropBody) : void
      {
         if(param1)
         {
            param1.removeEvent();
            param1.newRemoveEventListener("click",onMousePropHandler);
            param1.newRemoveEventListener("mouseOut",onMousePropHandler);
            param1.newRemoveEventListener("mouseOver",onMousePropHandler);
         }
      }
      
      private function removeLight() : void
      {
         if(this.contains(this.selectLight))
         {
            this.removeChild(this.selectLight);
         }
      }
      
      private function addLight(param1:PropBody) : void
      {
         this.selectLight.x = propMessage.x + param1.x;
         this.selectLight.y = propMessage.y + param1.y;
         this.addChild(this.selectLight);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         var _loc4_:Boolean = false;
         var _loc5_:WarnBar = null;
         if(param1.type == "event-out")
         {
            removeLight();
            return;
         }
         var _loc3_:PropBody = param1.currentTarget as PropBody;
         if(_loc3_.prop && param1.type == "mouseOver")
         {
            TipsManager.getIns().ShowPropTips(_loc3_.prop,_loc3_,"");
            this.addLight(_loc3_);
         }
         else
         {
            _loc2_ = propMessage.array.indexOf(_loc3_);
            _loc4_ = MazeDungeonManager.getIns().hasMaxLev({"subType":_loc3_.prop.ID});
            if(_loc4_)
            {
               _loc5_ = CreateComponent.createWarnBar(null,463);
               _loc5_.newAddEventListener("sure",onSureMazeClick);
               _loc5_.dataObj = _loc2_;
            }
            else
            {
               this.newDispatchEvent("event-click",{"index":_loc2_});
               this.removeFromParent();
            }
            TipsManager.getIns().removeTips();
         }
      }
      
      private function onSureMazeClick(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = param1.currentTarget as WarnBar;
         _loc2_.newRemoveEventListener("sure",onSureMazeClick);
         this.newDispatchEvent("event-click",{"index":_loc2_.dataObj});
         this.removeFromParent();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

