package controllers.battle
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.entitys.CharEntity;
   import com.wdcgame.engine.managers.ResourceManager;
   import com.wdcgame.engine.model.ResourceVO;
   import com.wdcgame.engine.model.UserVOBase;
   import com.wdcgame.engine.model.drops.DropParamBase;
   import com.wdcgame.utils.SimpleTextLog;
   import com.wdcgame.utils.Vector2D;
   import controllers.ModuleCommand;
   import models.managers.CommandModelManager;
   import models.managers.UserModelManager;
   import models.vo.BattleLevelParam;
   import models.vo.DropVO;
   import models.vo.MazeUserVO;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.container.layers.UIBattleLayerMediator;
   import viewers.entitys.others.FlyItemEntity;
   
   public class PickUpDropItemCmd extends ModuleCommand
   {
      
      public static const isNew:Boolean = false;
      
      private var dropvo:DropVO;
      
      private var dpar:DropParamBase;
      
      private var DropIndex:int;
      
      public function PickUpDropItemCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc15_:UserVOBase = null;
         var _loc4_:CharEntity = null;
         var _loc17_:PropVo = null;
         var _loc3_:Number = NaN;
         var _loc23_:Number = NaN;
         var _loc26_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc2_:Boolean = false;
         var _loc14_:Boolean = false;
         var _loc25_:int = 0;
         var _loc21_:ResourceVO = null;
         var _loc22_:String = null;
         var _loc16_:FlyItemEntity = null;
         var _loc19_:Vector2D = null;
         var _loc7_:Boolean = false;
         var _loc27_:Boolean = false;
         _loc14_ = false;
         var _loc5_:Boolean = false;
         var _loc10_:int = 0;
         var _loc28_:int = 0;
         var _loc24_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         "cmdPickUpDropItem";
         dpar = param1.getBody() as DropParamBase;
         dropvo = dpar.DropVo as DropVO;
         var _loc20_:GameObject = dpar.WhoPick as GameObject;
         if(_loc20_)
         {
            _loc4_ = _loc20_.getComponent(CharEntity) as CharEntity;
            if(_loc4_)
            {
               _loc15_ = _loc4_.userVo;
            }
         }
         if(dropvo && dropvo.getIsXP())
         {
            _loc15_.updateXP(dropvo.count);
            return;
         }
         if(dropvo.getIsItem())
         {
            _loc17_ = ItemVoManager.getIns().getPropVoById(Number(dropvo.subType));
            if(_loc17_.propType == 1014)
            {
               _loc3_ = Number(_loc17_.attributeV1);
               _loc23_ = 0;
               if(_loc17_.attributeT1 == "hpMax")
               {
                  _loc26_ = _loc15_.hpMax;
                  if(_loc15_ is MazeUserVO)
                  {
                     _loc26_ = _loc15_.allhpMax;
                  }
                  _loc23_ = _loc3_ * _loc26_;
                  _loc15_.updateHP(_loc23_,true,"pickupdropitem");
                  CommandModelManager.showAddHpNumber(_loc4_,_loc23_,null);
               }
               else if(_loc17_.attributeT1 == "mpMax")
               {
                  _loc9_ = _loc15_.mpMax;
                  if(_loc15_ is MazeUserVO)
                  {
                     _loc9_ = _loc15_.allmpMax;
                  }
                  _loc23_ = _loc3_ * _loc9_;
                  _loc15_.updateMp(_loc23_,true,"pickupdropitem");
                  CommandModelManager.showAddMpNumber(_loc4_,_loc23_,null);
               }
               if(dpar.onSyncFinish != null)
               {
                  dpar.onSyncFinish({"code":200});
               }
               return;
            }
         }
         if(dpar.PlayerUID != UserModelManager.getIns().playerUserVo1.userId)
         {
            return;
         }
         var _loc18_:Boolean = GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.difficult == 4;
         var _loc8_:Boolean = GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.difficult == 41;
         var _loc6_:Boolean = CommandModelManager.getCanPickUpDrop(dropvo);
         if(_loc6_)
         {
            dropvo.hasPick = true;
            _loc2_ = GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.difficult == 2;
            _loc14_ = GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isSingleThree();
            if(GameFrame.battleModelManager.levelInfo.isMultiplayer == false && !_loc2_ && !_loc14_ && !_loc18_ && !_loc8_)
            {
               if(dropvo.getIsEquip() || dropvo.getIsItem() || dropvo.getIsFeather() || dropvo.getIsRune())
               {
                  _loc25_ = int(dropvo.subType);
                  _loc25_ = ItemVoManager.getIns().getResourceIdById(_loc25_);
                  _loc21_ = ResourceManager.getIns().getResourceByID(_loc25_);
                  _loc22_ = _loc21_.getIcon1Url();
                  _loc16_ = new FlyItemEntity(_loc22_);
                  _loc16_.x = dpar.PickGlobalPoint.x;
                  _loc16_.y = dpar.PickGlobalPoint.y;
                  _loc19_ = UIBattleLayerMediator(facade.retrieveMediator("UIBattleLayerMediator")).getBagPos();
                  if(dropvo.getIsRune())
                  {
                     _loc19_ = UIBattleLayerMediator(facade.retrieveMediator("UIBattleLayerMediator")).getMagicWeaponPos();
                  }
                  _loc16_.FlyTo(_loc19_);
                  getTopLayer().addChild(_loc16_);
               }
            }
            _loc7_ = GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.countdownMode > 0;
            _loc27_ = GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isTeamThree();
            _loc14_ = GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isSingleThree();
            _loc5_ = GameFrame.battleModelManager.levelInfo && GameFrame.battleModelManager.levelInfo.Config.isNewSkyTree();
            _loc10_ = dropvo.DropIndex;
            if(dropvo.getIsRune() || _loc7_)
            {
               facade.sendNotification("requestRuneSync",{
                  "index":_loc10_,
                  "callBack":this.onSyncFinish
               });
            }
            else if(_loc5_)
            {
               facade.sendNotification("requestRuneSync",{
                  "index":_loc10_,
                  "callBack":this.onSyncFinish,
                  "route":"scene.copyHandler.getDungeonWingReward"
               });
            }
            else if(_loc27_ || _loc2_ || _loc14_ || _loc18_ || _loc8_)
            {
               this.DropIndex = _loc10_;
               facade.sendNotification("requestTeamThreeSync",{
                  "i":_loc10_,
                  "callBack":this.onSyncFinish2
               });
            }
            else
            {
               _loc28_ = int(BattleLevelParam(GameFrame.battleModelManager.levelInfo).MyRand);
               _loc24_ = int(BattleLevelParam(GameFrame.battleModelManager.levelInfo).ServerRand);
               _loc11_ = _loc24_ ^ _loc28_;
               _loc12_ = Math.ceil(Math.random() * 10000);
               _loc10_ = _loc10_ + _loc12_ ^ _loc11_;
               _loc13_ = _loc12_ ^ _loc28_;
               facade.sendNotification("requestSync",{
                  "index":_loc10_,
                  "key":_loc13_,
                  "callBack":this.onSyncFinish
               });
            }
         }
      }
      
      private function onSyncFinish(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc6_:* = null;
         var _loc5_:* = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         if(dpar)
         {
            if(dpar.onSyncFinish != null)
            {
               dpar.onSyncFinish(param1);
            }
         }
      }
      
      private function onSyncFinish2(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc7_:ResourceVO = null;
         var _loc6_:String = null;
         var _loc3_:FlyItemEntity = null;
         var _loc5_:Vector2D = null;
         var _loc4_:UIBattleLayerMediator = null;
         SimpleTextLog.getIns().log2("onSyncFinish2--->",JSON.stringify(param1));
         SimpleTextLog.getIns().log2("this.DropIndex=--->",this.DropIndex);
         if(param1.hasOwnProperty("code") && param1.code == 200)
         {
            if(dropvo.getIsEquip() || dropvo.getIsItem() || dropvo.getIsFeather() || dropvo.getIsRune())
            {
               _loc2_ = int(dropvo.subType);
               _loc2_ = ItemVoManager.getIns().getResourceIdById(_loc2_);
               _loc7_ = ResourceManager.getIns().getResourceByID(_loc2_);
               _loc6_ = _loc7_.getIcon1Url();
               _loc3_ = new FlyItemEntity(_loc6_);
               _loc3_.x = dpar.PickGlobalPoint.x;
               _loc3_.y = dpar.PickGlobalPoint.y;
               _loc4_ = UIBattleLayerMediator(facade.retrieveMediator("UIBattleLayerMediator"));
               if(_loc4_)
               {
                  _loc5_ = _loc4_.getBagPos();
               }
               else
               {
                  _loc5_ = Vector2D.getV2(313,555);
               }
               if(dropvo.getIsRune())
               {
                  _loc5_ = UIBattleLayerMediator(facade.retrieveMediator("UIBattleLayerMediator")).getMagicWeaponPos();
               }
               _loc3_.FlyTo(_loc5_);
               getTopLayer().addChild(_loc3_);
            }
         }
         else if(dpar)
         {
            if(dpar.onSyncFinish != null)
            {
               dpar.onSyncFinish(param1);
            }
         }
      }
   }
}

