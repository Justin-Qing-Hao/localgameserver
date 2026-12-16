package modules.person
{
   import models.vo.UserVO;
   import modules.BasicModule;
   
   public class PersonModule extends BasicModule
   {
      
      private var personView:PersonView;
      
      public var param:Object = {};
      
      public function PersonModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc2_:UserVO = param1 as UserVO;
         personView = new PersonView(this.moduleName);
         personView.setUserVo(_loc2_);
         personView.param = param;
         personView.x = 170;
         this.addChild(personView);
         this.addChild(this.getBtn("btn_close"));
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import controllers.ClickRoleHead;
import flash.events.MouseEvent;
import models.EquipmentParam;
import models.GameData;
import models.vo.UserVO;
import models.vo.players.ItemVo;
import modules.backpack.view.BodyView;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class PersonView extends BodyView
{
   
   private var _userVo:UserVO;
   
   public var param:Object;
   
   public function PersonView(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function createSelfView() : void
   {
   }
   
   override protected function addFashionBtn(param1:PropBody) : void
   {
   }
   
   override protected function setOpenPersonShow() : void
   {
      help.tip.addDisplayEvent("roleName",615);
      help.tip.addClickEvent("roleName",(function():*
      {
         var back:Function;
         return back = function():void
         {
            Unify.sendNotification("CMD_PERSON_SHOW",param,"personalShow");
         };
      })());
   }
   
   override protected function completeRender() : void
   {
      btnSz.currentPage = 0;
      checkFashion(btnSz.currentPage);
      setUid(_userVo.playerId);
      if(_userVo.equipments.weaponSpirit)
      {
         this.createWs(_userVo.equipments.weaponSpirit.id);
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      btnSz.currentPage = 1 - btnSz.currentPage;
      checkFashion(btnSz.currentPage);
      var _loc2_:EquipmentParam = new EquipmentParam();
      _loc2_.ChangeFashionSuit(userVo.userId,1,btnSz.currentPage == 1);
      roleDisplay.ChangeEquipment(_loc2_);
   }
   
   override public function checkFashion(param1:int) : void
   {
      var _loc2_:PropBody = null;
      var _loc3_:int = 0;
      if(param1 == 0)
      {
         _loc3_ = 2;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc3_];
            _loc2_.visible = false;
            if(_loc3_ < 6)
            {
               _loc2_.visible = true;
            }
            _loc3_++;
         }
      }
      else
      {
         _loc3_ = 2;
         while(_loc3_ < onePageNum)
         {
            _loc2_ = propMessage.propBodys[_loc3_];
            _loc2_.visible = false;
            if(_loc3_ >= 6)
            {
               _loc2_.visible = true;
            }
            if(_loc3_ == 3)
            {
               _loc2_.visible = true;
            }
            _loc3_++;
         }
      }
      propMessage.propBodys[onePageNum - 1].visible = true;
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop && param1.type == "mouseOver")
      {
         TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType,userVo);
      }
      if(param1.type == "click")
      {
         if(GameData.isDevelopLocal)
         {
            Unify.sendNotification("CMD_SAVE_BITMAP",userVo,"userVo");
         }
      }
   }
   
   override protected function setUserName() : void
   {
      txtName.text = Unify.getSimpleString(userVo.name);
   }
   
   override protected function updateFight(param1:Object = null) : void
   {
      if(this.parent)
      {
         fightPower.number = userVo.fightPower;
         if(Unify.uidIsMySelf(userVo.playerId))
         {
            if(fightPower && param1)
            {
               if(ClickRoleHead.index == 0)
               {
                  fightPower.number = param1.p1;
               }
               else
               {
                  fightPower.number = param1.p2;
               }
            }
         }
      }
   }
   
   public function createWs(param1:*) : void
   {
      var id:* = param1;
      var propBody:PropBody = new PropBody(MaterialManager.getIns().getMovieClip("wsBg"));
      mainPanel.addChild(propBody);
      propBody.addPropByItemVo(new ItemVo(id));
      propBody.x = 347;
      propBody.y = 114;
      propBody.addEventListener("mouseOver",function(param1:MouseEvent):void
      {
         TipsManager.getIns().ShowPropTips(propBody.prop,propBody);
      });
   }
   
   public function setUserVo(param1:UserVO) : void
   {
      _userVo = param1;
   }
   
   override protected function get userVo() : UserVO
   {
      return _userVo;
   }
}
