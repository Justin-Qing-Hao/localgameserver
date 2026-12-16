package modules.skill.view
{
   import controllers.ClickRoleHead;
   import models.vo.module.ChangeJobVo;
   import models.vo.module.ItemVoManager;
   import models.vo.module.RoleResetVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   
   public class ShowJob2 extends BasicView
   {
      
      private var items:Array = [];
      
      public function ShowJob2(param1:String)
      {
         this.moduleName = param1;
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClip("showJob2");
         _loc2_ = 1;
         while(_loc2_ <= 2)
         {
            _loc1_ = new Item(this.getMc("job2Item" + _loc2_));
            _loc1_.index = _loc2_;
            items.push(_loc1_);
            _loc2_++;
         }
         this.createTitleText(127,430,411,"",837);
      }
      
      public function setData(param1:Number) : void
      {
         var _loc9_:int = 0;
         var _loc8_:ChangeJobVo = null;
         var _loc5_:Item = null;
         var _loc2_:int = Unify.getRoleFrame(param1);
         var _loc7_:Array = Unify.vos("ChangeJob");
         var _loc4_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < _loc7_.length)
         {
            _loc8_ = _loc7_[_loc9_];
            if(_loc2_ == Unify.getRoleFrame(_loc8_.id))
            {
               if(_loc8_.roleGrade == 1)
               {
                  _loc4_.push(_loc8_);
               }
            }
            _loc9_++;
         }
         Unify.arraySortByParam(_loc4_,"id");
         _loc8_ = Unify.vo(ClickRoleHead.userVo.charId,"ChangeJob");
         var _loc6_:RoleResetVo = ItemVoManager.getIns().getConfigVoById(userVo.charId,"RoleReset") as RoleResetVo;
         var _loc3_:int = _loc6_ ? _loc6_.side : 0;
         _loc9_ = 0;
         while(_loc9_ < 2)
         {
            _loc5_ = items[_loc9_];
            _loc5_.setData(_loc4_[_loc9_]);
            _loc5_.btnJob2.visible = false;
            _loc5_.yzIcon.visible = false;
            if(_loc8_ == null)
            {
               _loc5_.setSide(_loc3_);
            }
            else if(_loc8_.roleGrade == 1)
            {
               if(_loc5_.vo.id == _loc8_.id)
               {
                  _loc5_.btnJob2.visible = true;
               }
            }
            _loc9_++;
         }
      }
   }
}

import com.wdcgame.engine.model.SkillConfigVO;
import com.wdcgame.net.AssetItem;
import com.wdcgame.net.AssetManager;
import com.wdcgame.net.AssetsURL;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ChangeJobVo;
import models.vo.module.ItemVoManager;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.Prop;
import modules.utils.prop.PropMessage;

class Item extends BasicView
{
   
   protected var txtName:TextField;
   
   public var btnJob2:SimpleButton;
   
   public var vo:ChangeJobVo;
   
   public var yzIcon:MovieClip;
   
   public var index:int;
   
   protected var skillZD:PropMessage;
   
   protected var cartoon:MovieClip;
   
   public function Item(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      txtName = this.createTextField(102,24,133,27,"center",20);
      this.addItem(txtName);
      btnJob2 = mainPanel.btnJob2;
      btnJob2.visible = false;
      yzIcon = mainPanel.yzIcon;
      yzIcon.visible = false;
      skillZD = createPropBodyMessageSkill(98,320,2,2,25,0,"skill_main");
      btnJob2.addEventListener("click",onClick);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      Unify.sendNotification("OPEN_UPGRADE_JOB2",vo);
   }
   
   protected function createPropBodyMessageSkill(param1:int = 0, param2:int = 0, param3:int = 1, param4:int = 0, param5:Number = 0, param6:Number = 0, param7:String = null) : PropMessage
   {
      var _loc8_:PropMessage = new PropMessage(MaterialManager.getIns().getClass(param7),param3,param4,param5,param6);
      mainPanel.addChild(_loc8_);
      _loc8_.x = param1;
      _loc8_.y = param2;
      return _loc8_;
   }
   
   private function addCartoon() : void
   {
      var _loc1_:String = null;
      if(cartoon)
      {
         cartoon.parent.removeChild(cartoon);
         cartoon = null;
      }
      if(vo.showSkill != "-1")
      {
         _loc1_ = AssetsURL.getAssetsUrl(vo.showSkill);
         AssetManager.getIns().loadAsset(_loc1_,"swf",onLoadComplete);
      }
   }
   
   private function onLoadComplete(... rest) : void
   {
      var _loc2_:AssetItem = rest[0];
      cartoon = _loc2_.loaderInfo.loader.content as MovieClip;
      cartoon.x = 162;
      cartoon.y = 246;
      mainPanel.addChild(cartoon);
   }
   
   public function setData(param1:ChangeJobVo) : void
   {
      var _loc5_:int = 0;
      var _loc4_:Prop = null;
      var _loc3_:SkillConfigVO = null;
      this.vo = param1;
      this.addCartoon();
      txtName.text = param1.targetName;
      removePropBodyAll(skillZD);
      var _loc2_:Array = param1.skillId.split(";");
      _loc5_ = 0;
      while(_loc5_ < _loc2_.length)
      {
         _loc4_ = new Prop(_loc2_[_loc5_]);
         _loc3_ = ItemVoManager.getIns().getSkillVo(_loc2_[_loc5_]);
         _loc4_.skillVo = _loc3_;
         skillZD.propBodys[_loc5_].addProp(_loc4_);
         _loc5_++;
      }
      addPropBodyEvent(skillZD);
   }
   
   public function setSide(param1:int) : void
   {
      if(param1 != 0)
      {
         btnJob2.visible = false;
         yzIcon.visible = false;
         if(param1 == index)
         {
            yzIcon.visible = true;
         }
      }
   }
}
