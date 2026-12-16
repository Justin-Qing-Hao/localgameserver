package modules.cbw
{
   import com.wdcgame.filters.Filter;
   import com.wdcgame.frame.ViewBasic;
   import flash.geom.Point;
   import models.configs.CardConfigVO;
   import models.proxys.CardProxy;
   
   public class CbwCard extends ViewBasic
   {
      
      private var _p:Point;
      
      private var _inKuan:Boolean;
      
      private var _data:Object;
      
      public function CbwCard(param1:Class, param2:Object)
      {
         this._data = param2;
         super(param1);
      }
      
      public function get config() : CardConfigVO
      {
         return CardProxy.getConfigById(data.card);
      }
      
      public function get data() : Object
      {
         return _data;
      }
      
      public function get cardType() : int
      {
         return config.cardType;
      }
      
      public function get inKuan() : Boolean
      {
         return _inKuan;
      }
      
      public function get p() : Point
      {
         return _p;
      }
      
      public function SetDragPoint(param1:Point) : void
      {
         _p = param1;
      }
      
      public function SetInKuan(param1:Boolean) : void
      {
         _inKuan = param1;
      }
      
      override public function Destroy() : void
      {
         this._data = null;
         super.Destroy();
      }
      
      public function UpdateTextByUse(param1:int) : void
      {
         this.mc["txt_card"].text = this.config.battleNum - param1 + "/" + this.config.battleNum;
         if(param1 >= this.config.battleNum)
         {
            this.mouseEnabled = false;
            this.filters = [Filter.grayFilter];
         }
         else
         {
            this.mouseEnabled = true;
            this.filters = null;
         }
      }
   }
}

