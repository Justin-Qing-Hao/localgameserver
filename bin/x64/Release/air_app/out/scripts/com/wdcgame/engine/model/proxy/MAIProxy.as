package com.wdcgame.engine.model.proxy
{
   import com.wdcgame.engine.ai.vo.AIConfigVO;
   import com.wdcgame.engine.ai.vo.BehaviorConfigVO;
   import com.wdcgame.engine.managers.BehaviorManager;
   import flash.system.System;
   
   public class MAIProxy extends BaseConfigProxy
   {
      
      public static const NAME:String = "MAIProxy";
      
      private var _bxml:XML;
      
      public var maiIsObject:Boolean;
      
      private var maiObj:Object;
      
      public function MAIProxy(param1:XML, param2:Object)
      {
         var _loc3_:XML = null;
         _bxml = param1;
         super("MAIProxy",null,"xml");
         parseAll(_bxml);
         System.disposeXML(param1);
         if(typeof param2 == "string")
         {
            _loc3_ = new XML(param2);
            parseAI(_loc3_);
            System.disposeXML(_loc3_);
         }
         else if(typeof param2 == "xml")
         {
            _loc3_ = param2 as XML;
            parseAI(_loc3_);
            System.disposeXML(_loc3_);
         }
         else
         {
            maiIsObject = true;
            maiObj = param2;
         }
      }
      
      protected function parseAll(param1:XML) : void
      {
         for each(var _loc2_:XML in param1.RECORD)
         {
            parse(_loc2_);
         }
      }
      
      protected function parseAI(param1:XML) : void
      {
         var _loc3_:AIConfigVO = null;
         for each(var _loc2_:XML in param1.RECORD)
         {
            _loc3_ = new AIConfigVO();
            _loc3_.buildFormXML(_loc2_);
            BehaviorManager.getIns().addAI(_loc3_);
         }
      }
      
      protected function parse(param1:XML) : void
      {
         var _loc2_:BehaviorConfigVO = new BehaviorConfigVO();
         _loc2_.buildFormXML(param1);
         BehaviorManager.getIns().addBehaVO(_loc2_);
      }
      
      public function parseAIByObject(param1:int) : AIConfigVO
      {
         var _loc2_:AIConfigVO = new AIConfigVO();
         _loc2_.buildFromObject(maiObj[param1]);
         BehaviorManager.getIns().addAI(_loc2_);
         return _loc2_;
      }
   }
}

