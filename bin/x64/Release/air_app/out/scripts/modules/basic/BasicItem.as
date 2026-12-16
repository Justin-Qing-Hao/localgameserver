package modules.basic
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   
   public class BasicItem extends BasicView
   {
      
      protected var txtName:TextField;
      
      public function BasicItem(param1:String = null)
      {
         this.moduleName = param1;
         super();
      }
      
      public function setPanelByMc(param1:MovieClip) : void
      {
         this.mainPanel = param1;
         this.panelInitComplete();
      }
      
      public function setPanelByLinkName(param1:String) : void
      {
         this.mainPanel = addMovieClip(param1);
         this.panelInitComplete();
      }
      
      protected function panelInitComplete() : void
      {
      }
      
      protected function addItem(param1:DisplayObject, param2:Number = -1, param3:Number = -1) : void
      {
         if(param2 != -1 && param3 != -1)
         {
            param1.x = param2;
            param1.y = param3;
         }
         this.mainPanel.addChild(param1);
      }
      
      protected function setName(param1:String, param2:int = 6) : void
      {
         this.txtName.text = Unify.getSimpleString(param1,param2);
      }
      
      protected function getStrColors(param1:Array, param2:Array, param3:Boolean = false) : String
      {
         return TipsManager.selectColors(param1,param2,param3);
      }
      
      protected function getStrColor(param1:String, param2:String) : String
      {
         return TipsManager.selectColor(param1,param2);
      }
   }
}

