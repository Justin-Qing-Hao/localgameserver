package viewers.component
{
   import flash.display.Sprite;
   
   public class IconSprite extends Sprite
   {
      
      public var data:Object;
      
      public function IconSprite(param1:String, param2:Function = null, param3:String = null)
      {
         super();
         addChild(new IconBase(param1,param2,param3));
      }
      
      public function Destroy() : void
      {
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         this.data = null;
      }
   }
}

