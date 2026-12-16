package prefabs.scripts
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.ComponentBase;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.ywxgame.models.manager.EventManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   
   public class AddStageEffectEntity extends ComponentBase
   {
      
      private var _mans:Array = [];
      
      private var _hasIn:Boolean;
      
      private var roleAddBuffs:Object;
      
      private var monsterBuffs:Array;
      
      public function AddStageEffectEntity()
      {
         super();
      }
      
      override public function Awake() : void
      {
         super.Awake();
         EventManager.on("evt_add_man_gameObject",this.onAddManGameObject);
      }
      
      override protected function doInAdvance(param1:Number) : void
      {
         var _loc2_:GameObject = null;
         var _loc3_:CharEntity = null;
         var _loc6_:int = 0;
         var _loc4_:Object = null;
         super.doInAdvance(param1);
         if(_mans.length > 0 && _hasIn)
         {
            while(_mans.length > 0)
            {
               _loc2_ = _mans.shift();
               _loc3_ = _loc2_.getComponent(CharEntity) as CharEntity;
               if(_loc3_)
               {
                  if(_loc2_.tag == "monster")
                  {
                     _loc6_ = 0;
                     while(_loc6_ < monsterBuffs.length)
                     {
                        _loc4_ = monsterBuffs[_loc6_];
                        for(var _loc5_:int in _loc4_)
                        {
                           if(_loc3_.manConfig.id == _loc5_)
                           {
                              createBuff(_loc3_,_loc4_[_loc5_]);
                           }
                        }
                        _loc6_++;
                     }
                  }
               }
            }
         }
      }
      
      private function createBuff(param1:CharEntity, param2:Array) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param2.length)
         {
            BuffManager.getIns().createBuffs(param2[_loc3_],param1,param1);
            _loc3_++;
         }
      }
      
      private function onAddManGameObject(param1:GameObject) : void
      {
         _mans.push(param1);
      }
      
      override public function TriggerIn(param1:Object) : void
      {
         var _loc6_:UserVO = null;
         var _loc8_:int = 0;
         var _loc2_:GameObject = null;
         var _loc5_:CharEntity = null;
         var _loc4_:int = 0;
         super.TriggerIn(param1);
         var _loc7_:String = this.gameObject.objectVo.properties.addBuffs;
         if(_loc7_)
         {
            roleAddBuffs = JSON.parse(_loc7_);
         }
         _hasIn = true;
         monsterBuffs = [];
         if(GameFrame.battleModelManager.levelInfo)
         {
            _loc8_ = 0;
            while(_loc8_ < GameFrame.battleModelManager.levelInfo.users.length)
            {
               _loc6_ = GameFrame.battleModelManager.levelInfo.users[_loc8_] as UserVO;
               if(_loc6_ && _loc6_.isDie == false && _loc6_.isNotJoinBattle == false)
               {
                  _loc2_ = GameFrame.battleModelManager.getEntityByUserVo(_loc6_);
                  if(_loc2_)
                  {
                     _loc5_ = _loc2_.getComponent(CharEntity) as CharEntity;
                     for(var _loc3_ in roleAddBuffs)
                     {
                        _loc4_ = UserModelManager.getRawCharId(_loc5_.manConfig.id);
                        if(int(_loc3_) == _loc4_)
                        {
                           createBuff(_loc5_,roleAddBuffs[_loc3_].roleBuffs);
                           monsterBuffs.push(roleAddBuffs[_loc3_].monsterBuffs);
                        }
                     }
                  }
               }
               _loc8_++;
            }
         }
      }
      
      override public function Destroy() : void
      {
         super.Destroy();
         EventManager.off("evt_add_man_gameObject",this.onAddManGameObject);
      }
   }
}

