package com.wdcgame.engine.managers
{
   import com.wdcgame.engine.ai.AITree;
   import com.wdcgame.engine.ai.behaviors.interfaceclass.ICompositeNode;
   import com.wdcgame.engine.ai.behaviors.node.BaseNode;
   import com.wdcgame.engine.ai.behaviors.node.CompositeNode;
   import com.wdcgame.engine.ai.vo.AIConfigVO;
   import com.wdcgame.engine.ai.vo.AINode;
   import com.wdcgame.engine.ai.vo.BehaviorConfigVO;
   import com.wdcgame.engine.ai.vo.IAIUnit;
   import com.wdcgame.engine.animation.IAnimatable;
   import com.wdcgame.engine.model.proxy.MAIProxy;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.utils.Alert;
   import com.wdcgame.utils.Singleton;
   import com.wdcgame.utils.StringUtil;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   public class BehaviorManager extends Singleton implements IAnimatable
   {
      
      private var _behavior:Dictionary = new Dictionary();
      
      private var _ais:Dictionary = new Dictionary();
      
      private var _aisArr:Array = [];
      
      private var _AIs:Vector.<AITree> = new Vector.<AITree>();
      
      private var _behaviorArr:Vector.<BehaviorConfigVO> = new Vector.<BehaviorConfigVO>();
      
      private var _time:Number = 1;
      
      public function BehaviorManager()
      {
         super();
      }
      
      public static function getIns() : BehaviorManager
      {
         return Singleton.getIns(BehaviorManager);
      }
      
      public static function init() : void
      {
      }
      
      public function addBehaVO(param1:BehaviorConfigVO) : void
      {
         _behavior[param1.id] = param1;
         _behaviorArr.push(param1);
      }
      
      public function getBehaVOById(param1:int) : BehaviorConfigVO
      {
         return _behavior[param1];
      }
      
      public function addAI(param1:AIConfigVO) : void
      {
         _ais[param1.id] = param1;
         _aisArr.push(param1);
      }
      
      public function removeAIByEntity(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:AITree = null;
         _loc3_ = 0;
         while(_loc3_ < _AIs.length)
         {
            _loc2_ = _AIs[_loc3_];
            if(IAIUnit(_loc2_.input).Id == param1)
            {
               _AIs.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
      }
      
      public function createAIByAIid(param1:int, param2:IAIUnit) : AITree
      {
         var _loc4_:MAIProxy = null;
         if(param1 <= 0)
         {
            return null;
         }
         var _loc3_:AIConfigVO = _ais[param1];
         if(!_loc3_)
         {
            _loc4_ = ApplicationFacade.getInstance().retrieveProxy("MAIProxy") as MAIProxy;
            if(_loc4_ && _loc4_.maiIsObject)
            {
               _loc3_ = _loc4_.parseAIByObject(param1);
               return createAI(_loc3_,param2);
            }
            Alert.show("找不到ai_" + param1);
            throw new Error("找不到ai_" + param1);
         }
         return createAI(_loc3_,param2);
      }
      
      private function createAI(param1:AIConfigVO, param2:IAIUnit) : AITree
      {
         var _loc3_:AITree = new AITree(param2);
         _loc3_.aiId = param1.id;
         _loc3_.Ver = param1.node.ver;
         buildAINode(param1.node,_loc3_,_loc3_);
         _loc3_.Reset();
         _AIs.push(_loc3_);
         return _loc3_;
      }
      
      private function buildAINode(param1:AINode, param2:CompositeNode, param3:CompositeNode) : void
      {
         var _loc9_:BaseNode = null;
         var _loc11_:int = 0;
         var _loc8_:AINode = null;
         var _loc4_:BehaviorConfigVO = null;
         var _loc10_:String = null;
         var _loc7_:String = null;
         var _loc6_:Class = null;
         var _loc5_:BaseNode = null;
         _loc11_ = 0;
         while(_loc11_ < param1.children.length)
         {
            _loc8_ = param1.children[_loc11_];
            _loc4_ = getBehaVOById(_loc8_.id);
            if(!_loc4_)
            {
               throw new Error("Behavior找不到=" + _loc8_.id);
            }
            _loc10_ = _loc4_.type;
            _loc10_ = StringUtil.toUpperCaseFirst(_loc10_);
            _loc7_ = "com.wdcgame.engine.ai.nodes." + _loc4_.name + _loc10_ + "Node";
            _loc6_ = getDefinitionByName(_loc7_) as Class;
            _loc5_ = new _loc6_();
            _loc5_.nodeName = _loc4_.name;
            _loc5_.root = param3;
            _loc5_.data = _loc4_;
            _loc5_.ainode = _loc8_;
            _loc5_.input = param3.input;
            _loc5_.priority = _loc4_.priority;
            param2.addNode(_loc5_);
            if(_loc9_)
            {
               _loc9_.next = _loc5_;
            }
            _loc9_ = _loc5_;
            if(_loc5_ is ICompositeNode)
            {
               buildAINode(_loc8_,_loc5_ as CompositeNode,param3);
            }
            _loc11_++;
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
      }
      
      public function destroy() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _AIs.length)
         {
            _AIs[_loc1_] = null;
            _loc1_++;
         }
         _AIs.length = 0;
      }
      
      public function get ais() : Dictionary
      {
         return _ais;
      }
      
      public function get behavior() : Dictionary
      {
         return _behavior;
      }
      
      public function get behaviorArr() : Vector.<BehaviorConfigVO>
      {
         return _behaviorArr;
      }
      
      public function get aisArr() : Array
      {
         return _aisArr;
      }
   }
}

