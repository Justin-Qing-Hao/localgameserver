package modules.fairy.view.item
{
   import com.ywxgame.models.manager.FairyManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.fairy.FairyIdVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.MaterialManager;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class FairySelect extends BasicViewNumPage
   {
      
      private var mcNumberBar:McNumberBar;
      
      private var data:Array;
      
      private var lightSelect:MovieClip;
      
      private var lightMove:MovieClip;
      
      private var currPropBody:PropBody;
      
      private var currSelect:int = 0;
      
      public function FairySelect(param1:MovieClip)
      {
         this.mainPanel = param1;
         this.moduleName = "fairy";
         super();
      }
      
      override protected function initialization() : void
      {
         lightSelect = MaterialManager.getIns().getMovieClip("selectLight");
         lightSelect.gotoAndStop(2);
         lightMove = MaterialManager.getIns().getMovieClip("selectLight");
         lightMove.gotoAndStop(1);
         lightMove.mouseEnabled = false;
         this.data = FairyManager.getIns().getFairyIdData();
         onePageNum = 6;
         propMessage = this.createPropBodyMessage(122,116,onePageNum,1,5,5);
         this.mainPanel.addChild(propMessage);
         this.createMcNumberBar();
      }
      
      private function createMcNumberBar() : void
      {
         var _loc1_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         mcNumberBar = new McNumberBar();
         mcNumberBar.setTotalPageUpdate(data.length,onePageNum);
         mcNumberBar.addMcItem(createMcButton("btn_remove",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",mainPanel),"add");
         mcNumberBar.addTextItem(_loc1_);
         mcNumberBar.newAddEventListener("change",onChange);
         mcNumberBar.reset();
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:FairyIdVo = null;
         var _loc3_:PropBody = null;
         var _loc4_:ItemVo = null;
         var _loc6_:ItemVo = null;
         this.removeLight(lightSelect);
         this.removeLight(lightMove);
         this.removePropBodyAll(propMessage);
         var _loc5_:int = int(param1.data) - 1;
         _loc8_ = 0;
         while(_loc8_ < onePageNum)
         {
            _loc7_ = _loc8_ + _loc5_ * onePageNum;
            if(_loc7_ < data.length)
            {
               _loc2_ = data[_loc7_];
               _loc3_ = propMessage.propBodys[_loc8_];
               _loc3_.data = _loc2_;
               _loc4_ = FairyManager.getIns().getItemVo(_loc2_.id);
               if(_loc4_)
               {
                  _loc3_.addPropByItemVo(_loc4_);
               }
               else
               {
                  _loc6_ = new ItemVo();
                  _loc6_.setItemIdNum(_loc2_.id,0);
                  _loc3_.addPropByItemVo(_loc6_);
               }
            }
            _loc8_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      protected function removeLight(param1:MovieClip) : void
      {
         if(param1.parent)
         {
            param1.parent.removeChild(param1);
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop)
         {
            if(param1.type == "click")
            {
               this.selectProp(_loc2_);
            }
            else if(param1.type == "mouseOver")
            {
               propMessage.addChild(lightMove);
               lightMove.x = _loc2_.x;
               lightMove.y = _loc2_.y;
               _loc2_.addEventListener("mouseOut",onOut);
            }
         }
      }
      
      private function onOut(param1:MouseEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         _loc2_.removeEventListener("mouseOut",onOut);
         this.removeLight(lightMove);
      }
      
      protected function selectProp(param1:PropBody) : void
      {
         currPropBody = param1;
         propMessage.addChild(lightSelect);
         lightSelect.x = param1.x;
         lightSelect.y = param1.y;
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function selectFirst() : void
      {
         this.selectProp(propMessage.propBodys[0]);
      }
      
      public function updateSelect() : void
      {
         this.data = FairyManager.getIns().getFairyIdData();
         mcNumberBar.reset();
         this.selectFirst();
      }
      
      public function update(param1:Object) : void
      {
         var _loc2_:ItemVo = FairyManager.getIns().getItemVo(currPropBody.prop.ID);
         currPropBody.addPropByItemVo(_loc2_);
      }
      
      override public function dispose() : void
      {
         if(isActivity)
         {
            mcNumberBar = null;
            currPropBody = null;
            data = null;
            lightSelect = null;
            lightMove = null;
         }
         super.dispose();
      }
   }
}

