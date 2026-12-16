package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.buff.BuffConfigVO;
   import com.wdcgame.engine.model.buff.BuffManager;
   import com.ywxgame.models.vo.BuffServerVo;
   import models.managers.BattleModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.BuffSceneConfigVo;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import prefabs.scripts.ManEntity;
   
   public class AddSceneBuffInBattleCmd extends SimpleCommand
   {
      
      public function AddSceneBuffInBattleCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc9_:int = 0;
         var _loc14_:UserVO = null;
         var _loc2_:GameObject = null;
         var _loc6_:ManEntity = null;
         var _loc10_:int = 0;
         var _loc3_:BuffServerVo = null;
         var _loc11_:BuffSceneConfigVo = null;
         var _loc12_:Number = NaN;
         var _loc4_:Boolean = false;
         var _loc5_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:BuffConfigVO = null;
         var _loc16_:Number = NaN;
         var _loc15_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         if(!_loc15_ || _loc15_.Config.enableSceneBuff == false)
         {
            return;
         }
         var _loc13_:Array = param1.getBody() as Array;
         _loc9_ = 0;
         while(_loc9_ < _loc15_.users.length)
         {
            _loc14_ = _loc15_.users[_loc9_] as UserVO;
            if(_loc14_)
            {
               if(_loc14_.isMe != false)
               {
                  _loc2_ = BattleModelManager.getIns().getEntityByUserVo(_loc14_);
                  if(_loc2_)
                  {
                     if(_loc15_.isMultiplayer == false)
                     {
                        _loc6_ = _loc2_.getComponent(ManEntity) as ManEntity;
                        _loc10_ = 0;
                        while(_loc10_ < _loc13_.length)
                        {
                           _loc3_ = _loc13_[_loc10_];
                           _loc11_ = ItemVoManager.getIns().getConfigVoById(_loc3_.buffId,"BuffScene") as BuffSceneConfigVo;
                           _loc12_ = _loc11_.buffId;
                           _loc4_ = false;
                           if(!_loc4_ && _loc11_.dungeonId && _loc11_.dungeonId.length > 0)
                           {
                              _loc5_ = [];
                              _loc8_ = 0;
                              while(_loc8_ < _loc11_.dungeonId.length)
                              {
                                 if(_loc11_.dungeonId[_loc8_] > 0)
                                 {
                                    _loc5_.push(_loc11_.dungeonId[_loc8_]);
                                 }
                                 _loc8_++;
                              }
                              if(_loc5_.length > 0 && _loc5_.indexOf(_loc15_.Config.id) < 0)
                              {
                                 _loc12_ = 0;
                              }
                           }
                           if(_loc12_ > 0)
                           {
                              _loc7_ = BuffManager.getIns().getBuffConfigById(_loc12_);
                              if(!(_loc7_ && _loc7_.effectScene && !_loc15_.Config.isTown))
                              {
                                 _loc16_ = _loc3_.totalTime;
                                 if(_loc3_.totalTime == -1)
                                 {
                                    _loc16_ = 2147483647;
                                 }
                                 BuffManager.getIns().removeEntityBuffByBuffId(_loc6_,[_loc12_]);
                                 BuffManager.getIns().createBuffs(_loc12_,_loc6_,_loc6_,null,{
                                    "nowTime":_loc3_.nowTime,
                                    "resourceId":_loc11_.resourceId,
                                    "id":_loc11_.id,
                                    "totalTime":_loc16_
                                 });
                              }
                           }
                           _loc10_++;
                        }
                     }
                  }
               }
            }
            _loc9_++;
         }
      }
   }
}

