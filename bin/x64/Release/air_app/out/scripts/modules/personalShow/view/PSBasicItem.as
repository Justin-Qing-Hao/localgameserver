package modules.personalShow.view
{
   import models.vo.players.ItemVo;
   import modules.basic.BasicItem;
   import modules.utils.IconLoad;
   import modules.utils.prop.Prop;
   import org.moon.event.MoonEvent;
   import org.moon.utils.Scale9Image;
   
   public class PSBasicItem extends BasicItem
   {
      
      protected var itemBg:Scale9Image;
      
      protected var iconLoad:IconLoad;
      
      protected var prop:Prop;
      
      protected var itemVo:ItemVo;
      
      public function PSBasicItem()
      {
         moduleName = "personalShow";
         super(moduleName);
         this.itemBg = new Scale9Image(this.getBitmap("itemBg"));
         this.addChild(this.itemBg);
         iconLoad = new IconLoad();
         iconLoad.newAddEventListener("complete",onComplete);
         this.addChild(iconLoad);
         this.txtName = this.createTextField(0,0,70,23);
      }
      
      public function setData(param1:Object) : void
      {
         if(prop)
         {
            prop.removeFromParent(true);
            prop = null;
         }
         itemVo = param1 as ItemVo;
         if(itemVo)
         {
            if(itemVo.data == "no activity")
            {
               this.imageIsGray(this,true);
            }
            else
            {
               this.imageIsGray(this,false);
            }
         }
      }
      
      protected function onComplete(param1:MoonEvent) : void
      {
      }
      
      override public function dispose() : void
      {
         iconLoad.removeFromParent(true);
         iconLoad = null;
         itemVo = null;
         itemBg = null;
         super.dispose();
      }
   }
}

