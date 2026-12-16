package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.utils.SimpleTextLog;
   import models.managers.BattleModelManager;
   import models.vo.DropVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import prefabs.DropDown;
   import viewers.entitys.others.FlyDropEntity;
   
   public class DropItemCmd extends SimpleCommand
   {
      
      private var _hasBaoXian:Boolean;
      
      public function DropItemCmd()
      {
         super();
         "cmdDropItem";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc11_:Number = NaN;
         var _loc2_:DropDown = null;
         var _loc9_:int = 0;
         var _loc5_:DropVO = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:GameObject = null;
         var _loc3_:DropParamBase = null;
         var _loc12_:DropParamBase = param1.getBody() as DropParamBase;
         _loc11_ = BattleModelManager.getIns().getRandomDirectX(true);
         _loc12_.Position.setXY(_loc12_.Position.x + _loc11_ * 20 * GameFrame.battleModelManager.getRandom("DropItemCmd1",true),_loc12_.Position.y);
         _loc12_.Position.setXY(_loc12_.Position.x,_loc12_.Position.y);
         var _loc8_:DropVO = _loc12_.DropVo as DropVO;
         SimpleTextLog.getIns().log2("DropItemCmd=",_loc12_.Position.x,_loc12_.Position.y,_loc8_.type);
         if(_loc8_.getIsExp())
         {
            facade.sendNotification("cmdPickUpDropItem",new DropParamBase(_loc8_,null,null,_loc12_.PlayerUID));
         }
         if(_loc8_.getIsPetExp())
         {
            facade.sendNotification("cmdPickUpDropItem",new DropParamBase(_loc8_,null,null,_loc12_.PlayerUID));
         }
         if(_loc8_.getIsSpirit())
         {
            facade.sendNotification("cmdPickUpDropItem",new DropParamBase(_loc8_,null,null,_loc12_.PlayerUID));
            _loc9_ = 1;
            if(_loc8_.count > 0)
            {
               _loc7_ = 2;
               _loc4_ = 20;
               _loc7_ = int(GameFrame.battleModelManager.levelInfo.users.length);
               _loc10_ = 0;
               while(_loc10_ < _loc7_)
               {
                  _loc6_ = GameFrame.battleModelManager.getEntityByUserVo(GameFrame.battleModelManager.levelInfo.users[_loc10_]);
                  if(_loc6_)
                  {
                     _loc5_ = _loc8_.clone();
                     _loc3_ = new DropParamBase(_loc12_.DropVo,_loc12_.Position.clone(),_loc12_.GlobalPoint,_loc12_.PlayerUID);
                     _loc3_.Position.setXY(_loc3_.Position.x,_loc12_.Position.y - 30);
                     _loc2_ = new DropDown(null,_loc3_,FlyDropEntity);
                     _loc2_.Entity.Follow(_loc6_);
                  }
                  _loc10_++;
               }
            }
         }
         else if(_loc8_.getIsItem() || _loc8_.getIsEquip() || _loc8_.getIsFeather() || _loc8_.getIsRune())
         {
            _loc2_ = new DropDown(null,_loc12_);
         }
      }
   }
}

