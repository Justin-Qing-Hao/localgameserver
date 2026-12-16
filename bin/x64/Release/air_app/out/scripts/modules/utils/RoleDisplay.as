package modules.utils
{
   import com.wdcgame.engine.display.GameObject;
   import com.wdcgame.engine.managers.ManModelManager;
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import models.EquipmentParam;
   import models.vo.UserVO;
   import models.vo.players.Equipment;
   import modules.basic.BasicView;
   import org.moon.basic.BasicUI;
   import prefabs.scripts.ManEntity;
   import viewers.component.ManDisplay;
   
   public class RoleDisplay extends BasicView
   {
      
      private var _isInitWardRobe:Boolean;
      
      private var _hitSprite:Sprite;
      
      protected var roleDisplay:ManDisplay;
      
      protected var uvo:UserVO;
      
      public var isOrigEquip:Boolean = false;
      
      public function RoleDisplay()
      {
         super();
      }
      
      public function get isInitWardRobe() : Boolean
      {
         return _isInitWardRobe;
      }
      
      public function set isInitWardRobe(param1:Boolean) : void
      {
         _isInitWardRobe = param1;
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
      
      public function createUser(param1:UserVO) : UserVO
      {
         var _loc2_:UserVO = new UserVO();
         _loc2_.buildFromUVO(param1);
         _loc2_.equipments = new Equipment();
         _loc2_.equipments.copyAllItemVo(param1.equipments.itemVos);
         _loc2_.equipments.setWardRobe(param1.equipments.wardRobe);
         _loc2_.showFashion = param1.showFashion;
         _loc2_.showWing = param1.showWing;
         _loc2_.showHalo = param1.showHalo;
         _loc2_.showTitle = param1.showTitle;
         _loc2_.ps = param1.ps;
         _loc2_.configVo = ManModelManager.getIns().getManById(param1.charId,true);
         _loc2_.clearTakeSkill();
         _loc2_.userId = param1.userId;
         _loc2_.haloFacadeId = param1.haloFacadeId;
         return _loc2_;
      }
      
      public function createRole(param1:UserVO) : void
      {
         removeRole();
         if(isInitWardRobe)
         {
            uvo = new UserVO();
            uvo.buildFromObject(param1.cloneToObject());
            this.initWardRobe();
            uvo.setTakeSkill(-1,-1,"");
            roleDisplay = new ManDisplay(uvo.charId,uvo,0,0);
         }
         else if(isOrigEquip)
         {
            uvo = new UserVO();
            uvo.buildFromObject(param1.cloneToObject());
            uvo.equipments = new Equipment();
            uvo.showFashion = uvo.showWing = uvo.showHalo = uvo.showTitle = 0;
            uvo.setTakeSkill(-1,-1,"");
            roleDisplay = new ManDisplay(uvo.charId,uvo,0,0);
         }
         else
         {
            roleDisplay = new ManDisplay(param1.charId,param1,0,0);
         }
         var _loc2_:GameObject = roleDisplay.gameObject;
         setNoMouseEvent(_loc2_);
         this.addChild(_loc2_);
         this.mouseChildren = false;
         this.buttonMode = false;
         this.mouseEnabled = false;
      }
      
      private function initWardRobe() : void
      {
         uvo.equipments = new Equipment();
         uvo.equipments.buildFromObject({});
         uvo.equipments.setWardRobe(userVo.equipments.wardRobe);
         uvo.showFashion = 1;
         uvo.configVo = ManModelManager.getIns().getManById(userVo.charId,true);
         uvo.clearTakeSkill();
         uvo.userId = userVo.userId;
      }
      
      public function showWing() : void
      {
         uvo.showWing = userVo.showWing;
         uvo.equipments.wing = userVo.equipments.wing;
      }
      
      public function updateEquipmentWardRobe() : void
      {
         var _loc1_:EquipmentParam = new EquipmentParam();
         _loc1_.ChangeFashionSuit(-1,-1,false);
         roleDisplay.ChangeEquipment(_loc1_);
      }
      
      public function get display() : ManDisplay
      {
         return roleDisplay;
      }
      
      public function get tempUserVo() : UserVO
      {
         return uvo;
      }
      
      public function get tempEquip() : Equipment
      {
         return uvo.equipments;
      }
      
      public function refresh() : void
      {
         var _loc1_:ManEntity = null;
         var _loc2_:EquipmentParam = null;
         if(roleDisplay && roleDisplay.gameObject)
         {
            _loc1_ = roleDisplay.gameObject.getComponent(ManEntity) as ManEntity;
            if(_loc1_)
            {
               _loc2_ = new EquipmentParam();
               _loc2_.ChangeFashionSuit(1,1,true);
               _loc1_.ChangeEquipment(_loc2_);
            }
         }
      }
      
      public function ChangeEquipment(param1:Object) : void
      {
         if(roleDisplay)
         {
            roleDisplay.ChangeEquipment(param1);
         }
      }
      
      public function set position(param1:Object) : void
      {
         this.x = param1.x;
         this.y = param1.y;
      }
      
      public function createHitArea(param1:int = 46, param2:int = 84, param3:uint = 16711680) : void
      {
         _hitSprite = BasicUI.getRect(param1,param2,param3,0,0,1);
         _hitSprite.y = -param2;
         _hitSprite.x = -param1 / 2;
         this.addChild(_hitSprite);
      }
      
      public function get hitSprite() : Sprite
      {
         return _hitSprite;
      }
      
      public function run() : void
      {
         if(roleDisplay.userMan)
         {
            roleDisplay.userMan.ToPlay("runNormal");
         }
         else
         {
            setTimeout(run,500);
         }
      }
      
      public function walk() : void
      {
         if(roleDisplay.userMan)
         {
            roleDisplay.userMan.ToPlay("walk");
         }
         else
         {
            setTimeout(walk,500);
         }
      }
      
      public function idel() : void
      {
         if(roleDisplay.userMan)
         {
            roleDisplay.userMan.ToPlay("idle");
         }
         else
         {
            setTimeout(idel,500);
         }
      }
      
      public function jumpUp() : void
      {
         if(roleDisplay.userMan)
         {
            roleDisplay.userMan.ToPlay("jumpNormal");
         }
         else
         {
            setTimeout(jumpUp,500);
         }
      }
      
      public function jumpDown() : void
      {
         if(roleDisplay.userMan)
         {
            roleDisplay.userMan.ToPlay("jumpDown");
         }
         else
         {
            setTimeout(jumpDown,500);
         }
      }
      
      override public function dispose() : void
      {
         this.removeRole();
         super.dispose();
      }
   }
}

