package modules.utils
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ManModelManager;
   import flash.display.Sprite;
   import models.EquipmentParam;
   import models.vo.UserVO;
   import models.vo.players.Equipment;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import org.moon.basic.BasicUI;
   import prefabs.scripts.ManDispEntity;
   import viewers.component.ManDisplay;
   
   public class ModuleRole extends BasicView
   {
      
      protected var roleDisplay:ManDisplay;
      
      protected var man:ManDispEntity;
      
      protected var isInit:Boolean;
      
      protected var hitPoint:Sprite;
      
      protected var hitRole:Sprite;
      
      protected var status:String;
      
      protected var uvo:UserVO;
      
      public function ModuleRole(param1:Boolean = true)
      {
         this.isInit = param1;
         super();
      }
      
      override protected function render() : void
      {
         this.createRole();
      }
      
      protected function removeRole() : void
      {
         if(roleDisplay)
         {
            if(roleDisplay.gameObject && this.contains(roleDisplay.gameObject))
            {
               this.removeChild(roleDisplay.gameObject);
            }
            roleDisplay.Destroy();
            roleDisplay = null;
         }
      }
      
      protected function createRole() : void
      {
         removeRole();
         if(!isInit)
         {
            roleDisplay = new ManDisplay(userVo.charId,userVo,0,0);
         }
         else
         {
            uvo = new UserVO();
            uvo.buildFromObject(userVo.cloneToObject());
            this.initFashion();
            uvo.setTakeSkill(-1,-1,"");
            roleDisplay = new ManDisplay(uvo.charId,uvo,0,0);
         }
         var _loc1_:GameObject = roleDisplay.gameObject;
         setNoMouseEvent(_loc1_);
         this.addChild(_loc1_);
         man = roleDisplay.userMan;
         if(man)
         {
            this.initCom();
         }
         else
         {
            roleDisplay.backUserManFun = backUserManFun;
         }
      }
      
      public function backUserManFun(param1:ManDispEntity) : void
      {
         man = param1;
         if(man)
         {
            this.initCom();
         }
      }
      
      protected function initCom() : void
      {
         this.newDispatchEvent("complete");
      }
      
      public function jumpUp() : void
      {
         this.update("jumpNormal");
      }
      
      public function jumpDown() : void
      {
         this.update("jumpDown");
      }
      
      public function get isJumpDown() : Boolean
      {
         return status == "jumpDown";
      }
      
      public function idle() : void
      {
         this.update("idle");
      }
      
      public function walk() : void
      {
         this.update("walk");
      }
      
      public function run() : void
      {
         this.update("runNormal");
      }
      
      public function die() : void
      {
         this.update("dead");
      }
      
      private function update(param1:String) : void
      {
         if(status != param1)
         {
            status = param1;
            if(man)
            {
               man.ToPlay(status);
            }
         }
      }
      
      public function createHitPoint(param1:Number = 1, param2:Number = 6, param3:Number = 6) : void
      {
         hitPoint = BasicUI.getRect(param2,param3,16711680,-param2 / 2,0,param1);
         this.addChild(hitPoint);
      }
      
      public function get hitAreaPoint() : Sprite
      {
         return hitPoint;
      }
      
      public function createHitRole(param1:Number = 1, param2:Number = 50, param3:Number = 80) : void
      {
         hitRole = BasicUI.getRect(param2,param3,16711680,-param2 / 2,-param3,param1);
         this.addChild(hitRole);
      }
      
      public function get hitAreaRolet() : Sprite
      {
         return hitRole;
      }
      
      public function getStatus() : String
      {
         return status;
      }
      
      private function initFashion() : void
      {
         uvo.equipments = new Equipment();
         uvo.equipments.buildFromObject({});
         uvo.showFashion = 0;
         uvo.showWing = 0;
         uvo.showHalo = 0;
         uvo.showTitle = 0;
         uvo.configVo = ManModelManager.getIns().getManById(userVo.charId,true);
         uvo.clearTakeSkill();
         uvo.userId = userVo.userId;
      }
      
      public function updateBodyFashion(param1:ItemVo, param2:int) : void
      {
         var _loc4_:String = null;
         var _loc3_:EquipmentParam = null;
         if(uvo)
         {
            _loc4_ = param1.part;
            _loc3_ = new EquipmentParam();
            if(param2 > 0)
            {
               uvo.equipments.addItem(param1);
            }
            else
            {
               uvo.equipments.removeItem(param1);
            }
            _loc3_.ChangeYf_Mz_Wp_Cb(uvo.userId,uvo.ps,_loc4_,param2);
            uvo.showFashion = 1;
            roleDisplay.ChangeEquipment(_loc3_);
         }
         else
         {
            new Error("请在构造函数传入的参数isInit为true");
         }
      }
      
      public function set position(param1:Object) : void
      {
         this.x = param1.x;
         this.y = param1.y;
      }
      
      override public function dispose() : void
      {
         if(roleDisplay)
         {
            roleDisplay.Destroy();
            roleDisplay = null;
         }
         super.dispose();
      }
   }
}

