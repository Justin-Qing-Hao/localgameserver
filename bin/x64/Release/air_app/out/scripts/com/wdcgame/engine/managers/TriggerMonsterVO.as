package com.wdcgame.engine.managers
{
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.StringUtil;
   import flash.geom.Rectangle;
   
   public class TriggerMonsterVO extends ObjectVO
   {
      
      private var _rec:Rectangle;
      
      public var points:Vector.<int>;
      
      public var whoTriggerTag:Array;
      
      public var screen:int = 1;
      
      public var triggerNames:Array;
      
      public function TriggerMonsterVO()
      {
         super();
      }
      
      public function get Rect() : Rectangle
      {
         if(!_rec)
         {
            _rec = new Rectangle(this.x,this.y,this.width,this.height);
         }
         return _rec;
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc4_:int = 0;
         super.buildFromObject(param1);
         this.points = new Vector.<int>();
         this.whoTriggerTag = String(param1.properties["whoTriggerTag"]).split(";");
         var _loc3_:Array = [];
         var _loc2_:String = param1.properties.points;
         if(StringUtil.isWhitespace(_loc2_) == false)
         {
            _loc3_ = _loc2_.split(";");
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            this.points.push(int(_loc3_[_loc4_]));
            _loc4_++;
         }
         if(param1.properties.hasOwnProperty("screen"))
         {
            this.screen = param1.properties["screen"];
         }
         if(param1.properties.hasOwnProperty("triggerNames"))
         {
            this.triggerNames = param1.properties["triggerNames"].split(";");
         }
         this.properties = param1.properties;
      }
   }
}

