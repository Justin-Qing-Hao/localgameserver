package com.ywxgame.models.vo
{
   import com.wdcgame.utils.VoBasic;
   import com.ywxgame.models.manager.UnionManager;
   import models.vo.module.WishVo;
   import modules.utils.Unify;
   
   public class WishServerVo extends VoBasic
   {
      
      public var id:int;
      
      public var poscnt:int = 0;
      
      public var rewardUser:Object;
      
      public var pos:int = 0;
      
      public var vo:WishVo;
      
      public var playerName:String = "";
      
      public function WishServerVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         vo = Unify.vo(id,"Wish") as WishVo;
         pos = vo.wishPos;
      }
      
      public function get isWorld() : Boolean
      {
         return vo.unionType == 0;
      }
      
      public function get isMyCamp() : Boolean
      {
         var _loc1_:int = UnionManager.getIns().hasUnion ? UnionManager.getIns().camp : 0;
         if(vo.unionType > 0)
         {
            return vo.unionType - 10 == _loc1_;
         }
         return false;
      }
      
      public function getCloneVo(param1:String) : WishServerVo
      {
         var _loc2_:WishServerVo = new WishServerVo();
         _loc2_.buildFromObject(this.cloneToObject());
         _loc2_.playerName = param1;
         return _loc2_;
      }
   }
}

