package viewers.component
{
   import com.wdcgame.frame.ViewBasic;
   import flash.display.DisplayObjectContainer;
   import models.managers.ModelManager;
   
   public class IconItem extends ViewBasic
   {
      
      private var itemId:int;
      
      private var itemNum:int;
      
      public function IconItem(param1:int, param2:int, param3:Boolean)
      {
         this.itemNum = param2;
         this.itemId = param1;
         var _loc4_:Class = ModelManager.getMissionClass("itemP");
         super(_loc4_);
         setMouseEnable(param3);
      }
      
      public function setMouseEnable(param1:Boolean) : void
      {
         if(param1 == false)
         {
            this.mouseEnabled = this.mouseChildren = false;
         }
      }
      
      override protected function drawUI() : void
      {
         super.drawUI();
         var _loc2_:String = ModelManager.getItemResVo(this.itemId).getIcon2Url();
         var _loc1_:IconBase = new IconBase(_loc2_);
         mc.addChild(_loc1_);
         DisplayObjectContainer(mc).swapChildren(mc.txt_num,_loc1_);
         mc.txt_num.text = itemNum.toString();
         trace("mc.txt_num.text=" + mc.txt_num.text);
      }
   }
}

