package modules.fairySend.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.module.FairySendVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicViewNumPageArrowNoText;
   import modules.fairySend.model.FSendManager;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class FSSelectView extends BasicViewNumPageArrowNoText
   {
      
      public var itemVo:ItemVo;
      
      private var lightSelect:MovieClip;
      
      private var lightMove:MovieClip;
      
      private var txtTip:TextField;
      
      public function FSSelectView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc1_:int = 0;
         mainPanel = addMovieClipAt("selectPanel");
         super.render();
         txtTip = this.createTextField(328,235,268,25,"center",18);
         onePageNum = 6;
         propMessage = this.createPropBodyMessage(0,0,onePageNum,onePageNum);
         _loc1_ = 0;
         while(_loc1_ < onePageNum)
         {
            items.push(propMessage.propBodys[_loc1_]);
            _loc1_++;
         }
         Unify.displayRank(items,onePageNum,5,0,274,282);
         lightMove = MaterialManager.getIns().getLightMc(1);
         lightSelect = MaterialManager.getIns().getLightMc(2);
         lightMove.mouseEnabled = false;
      }
      
      public function setData(param1:Object) : void
      {
         this.setVosData(FSendManager.getIns().select2(FairySendVo(param1)));
         createMcNumberBar();
         this.buttonIsGray(this.getBtn("btnGo"),!this.vos.length > 0);
         txtTip.text = String(param1.describe).split("\n")[1];
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:PropBody = null;
         Unify.hide(items);
         this.removeLight(lightMove);
         this.removeLight(lightSelect);
         this.removePropBodyAll(propMessage);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.addPropByItemVo(vos[_loc3_]);
            }
            _loc4_++;
         }
         this.addPropBodyEvent(propMessage);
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
               _loc2_.removeEventListener("mouseOut",onOut);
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
      
      protected function removeLight(param1:MovieClip) : void
      {
         if(param1.parent)
         {
            param1.parent.removeChild(param1);
         }
      }
      
      protected function selectProp(param1:PropBody) : void
      {
         itemVo = param1.prop.itemVo;
         propMessage.addChild(lightSelect);
         lightSelect.x = param1.x;
         lightSelect.y = param1.y;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

