package com.wdcgame.prefabs.scripts
{
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.Collision2D;
   import com.wdcgame.engine.phys.RigidBody;
   import com.wdcgame.tile.model.ObjectVO;
   import com.wdcgame.utils.Debug;
   import com.wdcgame.utils.StringUtil;
   
   public class DeadEntity extends ComponentBase
   {
      
      private var rigid:RigidBody;
      
      private var objectVo:ObjectVO;
      
      public function DeadEntity(param1:ObjectVO)
      {
         super();
         this.objectVo = param1;
      }
      
      override public function Awake() : void
      {
         super.Awake();
         this.rigid = gameObject.getComponent(RigidBody) as RigidBody;
      }
      
      override public function OnCollisionEnter(param1:Collision2D) : void
      {
         var _loc3_:CharEntity = null;
         var _loc2_:String = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         super.OnCollisionEnter(param1);
         if(param1.body == this.rigid)
         {
            _loc2_ = this.objectVo.properties["whoTriggerTag"];
            if(StringUtil.isWhitespace(_loc2_))
            {
               _loc3_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
               if(_loc3_)
               {
                  _loc3_.GoToDie();
                  Debug.Log("dead=" + this);
               }
            }
            else
            {
               _loc4_ = _loc2_.split(";");
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  if(_loc4_[_loc5_] == "all" || param1.otherGameObject.tags.indexOf(_loc4_[_loc5_]) > -1)
                  {
                     _loc3_ = param1.otherGameObject.getComponent(CharEntity) as CharEntity;
                     if(_loc3_)
                     {
                        if(_loc3_.userVo)
                        {
                           _loc3_.userVo.updateHP(-_loc3_.userVo.allhpMax,false,"deadentity");
                        }
                        else
                        {
                           _loc3_.GoToDie();
                        }
                     }
                  }
                  _loc5_++;
               }
            }
         }
      }
   }
}

