package viewers.component
{
   import flash.display.Sprite;
   
   public class WButtonHasHit extends WButton
   {
      
      private var _hit:Sprite = new Sprite();
      
      public function WButtonHasHit(param1:Array, param2:Boolean = true)
      {
         _hit.addChild(param1[3]);
         param1[3] = _hit;
         super(param1,param2);
         this.removeEventListener("mouseOver",onMouserOver);
         this.removeEventListener("mouseOut",onMouserOut);
         this.removeEventListener("mouseDown",onD);
         this.removeEventListener("mouseUp",onU);
         if(_hit)
         {
            _hit.alpha = 0;
            buttonMode = false;
            _hit.addEventListener("mouseOver",onMouserOver);
            _hit.addEventListener("mouseOut",onMouserOut);
            _hit.addEventListener("mouseDown",onD);
            _hit.addEventListener("mouseUp",onU);
            _hit.buttonMode = true;
         }
      }
      
      public function get hit() : Sprite
      {
         return _hit;
      }
      
      override protected function setV(param1:int) : void
      {
         super.setV(param1);
         _hit.visible = true;
      }
      
      override public function set enabled(param1:Boolean) : void
      {
         if(param1)
         {
            if(this._hit.hasEventListener("mouseOver"))
            {
               return;
            }
            this._hit.addEventListener("mouseOver",onMouserOver);
            this._hit.addEventListener("mouseOut",onMouserOut);
            this._hit.addEventListener("mouseDown",onD);
            this._hit.addEventListener("mouseUp",onU);
            this._hit.buttonMode = true;
         }
         else
         {
            this._hit.removeEventListener("mouseOver",onMouserOver);
            this._hit.removeEventListener("mouseOut",onMouserOut);
            this._hit.removeEventListener("mouseDown",onD);
            this._hit.removeEventListener("mouseUp",onU);
            setV(0);
            this._hit.buttonMode = false;
         }
      }
   }
}

