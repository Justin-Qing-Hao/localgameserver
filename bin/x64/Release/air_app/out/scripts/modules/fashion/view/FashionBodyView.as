package modules.fashion.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.fashion.utils.FashionConst;
   import modules.utils.prop.Prop;
   import modules.utils.prop.PropBody;
   
   public class FashionBodyView extends FashionBagView
   {
      
      private var light:MovieClip;
      
      public function FashionBodyView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         panelName = "bodyPanel";
      }
      
      override protected function render() : void
      {
         onePageNum = 3;
         mainPanel = addMovieClip(panelName);
         setPosition(552,82);
         createView();
         light = getMovieClip("effect");
         light.mouseEnabled = false;
      }
      
      override protected function createView() : void
      {
         var _loc4_:int = 0;
         var _loc1_:PropBody = null;
         propMessage = createPropBodyMessage(22,39,onePageNum,onePageNum,28);
         var _loc2_:Array = ["幻兵","幻衣","幻饰"];
         var _loc3_:Array = ["fashionWeapon","fashionArmor","fashionHelmet"];
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc4_];
            _loc1_.data = _loc3_[_loc4_];
            _loc1_.addEquipName(_loc2_[_loc4_]);
            _loc4_++;
         }
         updateProp();
      }
      
      private function updateProp() : void
      {
         var _loc5_:int = 0;
         var _loc1_:PropBody = null;
         var _loc4_:int = 0;
         var _loc3_:ItemVo = null;
         var _loc2_:Equipment = userVo.equipments;
         removePropBodyAll(propMessage);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc1_ = propMessage.propBodys[_loc5_];
            _loc1_.icon.visible = true;
            _loc4_ = 0;
            while(_loc4_ < _loc2_.itemVos.length)
            {
               _loc3_ = _loc2_.itemVos[_loc4_];
               _loc3_ = _loc3_.clone;
               if(_loc1_.data == _loc3_.part)
               {
                  _loc1_.addPropByItemVo(_loc3_);
                  _loc1_.icon.visible = false;
               }
               _loc4_++;
            }
            _loc5_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      public function update(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:ItemVo = null;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc4_];
            if(_loc2_.prop)
            {
               removePropEvent(_loc2_.prop);
               _loc3_ = _loc2_.prop.itemVo;
               if(light.parent == _loc2_)
               {
                  _loc3_.buildFromObject(param1);
               }
               _loc2_.addPropByItemVo(_loc3_);
            }
            _loc4_++;
         }
         addPropBodyEvent(propMessage);
         if(light && light.parent)
         {
            light.parent.addChild(light);
         }
      }
      
      public function openModuleParam(param1:Object) : void
      {
         var _loc5_:int = 0;
         var _loc2_:PropBody = null;
         var _loc4_:ItemVo = null;
         var _loc3_:ItemVo = param1 as ItemVo;
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc5_];
            if(_loc2_.prop)
            {
               _loc4_ = _loc2_.prop.itemVo;
               if(_loc4_.id == _loc3_.id)
               {
                  this.sendMessage(_loc2_);
                  break;
               }
            }
            _loc5_++;
         }
      }
      
      override protected function onDown(param1:MouseEvent) : void
      {
         var _loc3_:Prop = param1.currentTarget as Prop;
         var _loc2_:PropBody = _loc3_.parent as PropBody;
         this.sendMessage(_loc2_);
      }
      
      protected function sendMessage(param1:PropBody) : void
      {
         param1.addIcon(light,-15,-15);
         FashionConst.panelName = panelName;
         this.newDispatchEvent("event-down",param1.prop.itemVo);
      }
      
      public function clearData() : void
      {
         if(light && light.parent)
         {
            light.parent.removeChild(light);
         }
      }
      
      public function updateRole() : void
      {
         updateProp();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

