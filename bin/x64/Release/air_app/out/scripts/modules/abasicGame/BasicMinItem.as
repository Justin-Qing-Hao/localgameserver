package modules.abasicGame
{
   import flash.display.MovieClip;
   import modules.basic.BasicView;
   
   public class BasicMinItem extends BasicView
   {
      
      protected var sign:int = 1;
      
      protected var data:BMItemVo;
      
      public var canHit:Boolean = true;
      
      public function BasicMinItem()
      {
         super();
      }
      
      public function setData(param1:*, param2:BMItemVo) : void
      {
         this.moduleName = param1;
         this.data = param2;
         this.initData();
      }
      
      protected function initData() : void
      {
         this.x = this.y = 0;
         this.scaleX = this.scaleY = 1;
         this.canHit = true;
         this.alpha = 1;
         this.sign = 1;
         this.mainPanel = this.addMovieClip("item_" + data.id);
         if(this.mainPanel.hit)
         {
            this.mainPanel.hit.alpha = 0;
         }
         if(this.mainPanel.dieHit)
         {
            this.mainPanel.dieHit.alpha = 0;
         }
      }
      
      public function checkHit() : void
      {
         if(itemVo.hitIsDestroy == 1)
         {
            this.canHit = false;
         }
      }
      
      public function onLoop() : void
      {
      }
      
      public function get itemVo() : BMItemVo
      {
         return data;
      }
      
      public function get hit() : MovieClip
      {
         return this.mainPanel.hit;
      }
      
      public function get dieHit() : MovieClip
      {
         return this.mainPanel.dieHit;
      }
      
      override public function dispose() : void
      {
         this.data = null;
         super.dispose();
      }
   }
}

