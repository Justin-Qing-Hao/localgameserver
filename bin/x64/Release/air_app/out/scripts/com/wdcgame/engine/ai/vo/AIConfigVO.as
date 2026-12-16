package com.wdcgame.engine.ai.vo
{
   import com.wdcgame.utils.VoBasic;
   
   public class AIConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var node:AINode;
      
      public function AIConfigVO()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         var _loc2_:int = 0;
         var _loc3_:AINode = null;
         super.buildFormXML(param1);
         node = new AINode();
         node.children = [];
         node.parent = null;
         node.ver = param1.ver;
         for each(var _loc4_:XML in param1.nodes.node)
         {
            _loc2_ = int(_loc4_.id.toString());
            _loc3_ = new AINode();
            _loc3_.id = _loc2_;
            _loc3_.parent = node;
            _loc3_.rand = _loc4_.rand.toString().split(";");
            node.children.push(_loc3_);
            _loc3_.children = [];
            build(_loc4_,_loc3_);
         }
      }
      
      private function build(param1:XML, param2:AINode) : void
      {
         var _loc3_:int = 0;
         var _loc4_:AINode = null;
         for each(var _loc5_:XML in param1.nodes.node)
         {
            _loc3_ = int(_loc5_.id.toString());
            _loc4_ = new AINode();
            _loc4_.children = [];
            _loc4_.id = _loc3_;
            _loc4_.rand = _loc5_.rand.toString().split(";");
            _loc4_.parent = param2;
            build(_loc5_,_loc4_);
            param2.children.push(_loc4_);
         }
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         node = new AINode();
         node.children = [];
         node.parent = null;
         buildObjectChild(param1.children,node);
      }
      
      private function buildObjectChild(param1:Array, param2:AINode) : void
      {
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:AINode = null;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc5_ = param1[_loc6_];
            _loc3_ = int(_loc5_.id);
            _loc4_ = new AINode();
            _loc4_.children = [];
            _loc4_.id = _loc3_;
            _loc4_.rand = _loc5_.rand;
            _loc4_.parent = param2;
            buildObjectChild(_loc5_.children,_loc4_);
            param2.children.push(_loc4_);
            _loc6_++;
         }
      }
   }
}

