package modules.wing.view.item
{
   import com.ywxgame.models.manager.WingManager;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingIdVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.MaterialManager;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class WingSelect extends BasicViewNumPage
   {
      
      private var mcNumberBar:McNumberBar;
      
      private var data:Array;
      
      private var lightSelect:MovieClip;
      
      private var lightMove:MovieClip;
      
      private var currPropBody:PropBody;
      
      private var markSkill1:MovieClip;
      
      private var markSkill2:MovieClip;
      
      public function WingSelect(param1:MovieClip)
      {
         this.mainPanel = param1;
         this.moduleName = "wing";
         super();
      }
      
      override protected function initialization() : void
      {
         lightSelect = MaterialManager.getIns().getMovieClip("selectLight");
         lightSelect.gotoAndStop(2);
         lightMove = MaterialManager.getIns().getMovieClip("selectLight");
         lightMove.gotoAndStop(1);
         lightMove.mouseEnabled = false;
         this.data = WingManager.getIns().getWingIdData();
         onePageNum = 6;
         propMessage = this.createPropBodyMessage(116,116,onePageNum,1,5,5);
         this.mainPanel.addChild(propMessage);
         markSkill1 = this.getMovieClip("markSkill");
         markSkill1.visible = false;
         propMessage.addChild(markSkill1);
         markSkill2 = this.getMovieClip("markSkill");
         markSkill2.visible = false;
         propMessage.addChild(markSkill2);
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
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:ItemVo = null;
         var _loc2_:WingIdVo = null;
         var _loc3_:PropBody = null;
         this.removeLight(lightSelect);
         this.removeLight(lightMove);
         this.removePropBodyAll(propMessage);
         var _loc4_:int = int(param1.data) - 1;
         _loc7_ = 0;
         while(_loc7_ < onePageNum)
         {
            _loc6_ = _loc7_ + _loc4_ * onePageNum;
            if(_loc6_ < data.length)
            {
               _loc5_ = new ItemVo();
               _loc2_ = data[_loc6_];
               _loc5_.setItemIdNum(_loc2_.id,0);
               _loc5_.level = _loc2_.level;
               _loc3_ = propMessage.propBodys[_loc7_];
               _loc3_.data = _loc2_;
               _loc3_.addPropByItemVo(_loc5_);
            }
            _loc7_++;
         }
         addPropBodyEvent(propMessage);
         updateWingSkill();
         this.selectProp(propMessage.propBodys[0]);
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
      
      public function update(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc3_:PropBody = null;
         var _loc4_:ItemVo = null;
         this.data = WingManager.getIns().getWingIdData();
         var _loc5_:int = int(propMessage.propBodys.length);
         var _loc2_:int = param1.data == null ? int(param1.id) : int(param1.data.id);
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc3_ = propMessage.propBodys[_loc6_];
            if(_loc3_.prop)
            {
               if(_loc3_.data.id == _loc2_)
               {
                  _loc3_.removeProp();
                  _loc4_ = WingManager.getIns().getWingItemVo(_loc2_);
                  _loc3_.addPropByItemVo(_loc4_);
                  this.selectProp(_loc3_);
               }
            }
            _loc6_++;
         }
      }
      
      public function updateWingSkill() : void
      {
         var _loc9_:int = 0;
         var _loc2_:PropBody = null;
         var _loc8_:int = 0;
         var _loc5_:MovieClip = null;
         var _loc6_:int = 0;
         var _loc4_:ItemVo = null;
         markSkill1.visible = false;
         markSkill2.visible = false;
         var _loc3_:Array = [markSkill1,markSkill2];
         var _loc1_:Array = [Unify.u1.wingSkill];
         if(Unify.hasP2)
         {
            _loc1_.push(Unify.u2.wingSkill);
         }
         var _loc7_:int = int(propMessage.propBodys.length);
         _loc9_ = 0;
         while(_loc9_ < _loc7_)
         {
            _loc2_ = propMessage.propBodys[_loc9_];
            if(_loc2_.prop)
            {
               _loc8_ = 0;
               while(_loc8_ < _loc1_.length)
               {
                  _loc5_ = _loc3_[_loc8_];
                  _loc6_ = int(_loc1_[_loc8_]);
                  _loc4_ = WingManager.getIns().getWingItemVo(_loc2_.data.id);
                  if(_loc4_ && _loc4_.wingSkillId > 0 && _loc6_ == _loc4_.wingSkillId)
                  {
                     _loc5_.visible = true;
                     _loc5_.x = _loc2_.x + 66;
                     _loc5_.y = _loc2_.y + 2;
                     break;
                  }
                  _loc8_++;
               }
            }
            _loc9_++;
         }
      }
      
      public function updateRole() : void
      {
         this.selectProp(currPropBody);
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

