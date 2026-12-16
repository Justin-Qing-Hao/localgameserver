package modules.shopMore.view
{
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ShopMoreVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.shop.model.ShopProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class SMoreView extends BasicView
   {
      
      public function SMoreView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc6_:int = 0;
         var _loc5_:ShopMoreVo = null;
         var _loc2_:McButton = null;
         var _loc4_:TextField = null;
         mainPanel = addMovieClipAt("shopMore");
         super.render();
         help = new BasicHelp(mainPanel);
         var _loc3_:Array = Unify.vos("ShopMore");
         var _loc1_:Array = [];
         _loc6_ = 0;
         for(; _loc6_ < _loc3_.length; _loc6_++)
         {
            _loc5_ = _loc3_[_loc6_];
            if(_loc5_.type == 2)
            {
               if(_loc5_.activityId)
               {
                  if(!DateModelManager.getIns().isTimeWithinByActivityId(_loc5_.activityId))
                  {
                     continue;
                  }
               }
               _loc2_ = this.createMcButton(null,null,"btnShop");
               _loc4_ = this.createTextField(51,12,84,27,"center",20,0);
               _loc4_.text = _loc5_.shopName;
               _loc2_.data = _loc5_;
               _loc2_.buttonmc.addChild(_loc4_);
               _loc2_.buttonmc.name = "btn_" + _loc6_;
               mainPanel.addChild(_loc2_.buttonmc);
               help.tip.addDisplayEvent(_loc2_.buttonmc.name,0,_loc5_.tips);
               _loc1_.push(_loc2_.buttonmc);
            }
         }
         Unify.displayRank(_loc1_,4,0,20,168,183);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         var _loc3_:ShopProxy = new ShopProxy();
         if(_loc2_.data.openModule)
         {
            if(_loc2_.data.openModule == "union")
            {
               this.newDispatchEvent("event-click",_loc2_.data);
            }
            else
            {
               _loc3_.openModule(_loc2_.data.openModule,"shop",true);
            }
         }
         else
         {
            _loc3_.openModule("shop",_loc2_.data.shopType,true);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

