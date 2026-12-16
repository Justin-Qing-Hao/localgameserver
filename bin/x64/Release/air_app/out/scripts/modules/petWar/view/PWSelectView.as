package modules.petWar.view
{
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.text.TextField;
   import models.vo.pet.PetBattleLockerVo;
   import models.vo.pet.PetInfoVo;
   import modules.basic.BasicViewNumPage;
   import modules.petWar.model.PetWarProxy;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class PWSelectView extends BasicViewNumPage
   {
      
      private var items:Array = [];
      
      private var datas:Array = [];
      
      private var param:Object = {};
      
      protected var mcNumberBar:McNumberBar;
      
      public function PWSelectView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PetItem = null;
         mainPanel = addMovieClipAt("petSelectPanel");
         super.render();
         onePageNum = 3;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new PetItem(this.getMc("item" + _loc2_));
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
         this.createTitleText(313,425,324,"",1195,"center",16);
         this.createTitleText(313,458,324,"",1196,"center",16,10705462);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PetInfoVo = null;
         param["id"] = param1;
         var _loc5_:PetBattleLockerVo = Unify.vo(param1,"PetBattleLocker");
         datas = [_loc5_];
         var _loc3_:Array = PetHorseManager.getIns().bagPets;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(_loc2_.configVo.series == param1)
            {
               datas.push(_loc2_);
            }
            _loc4_++;
         }
         total = datas.length;
         this.createMcNumberBar();
      }
      
      protected function createMcNumberBar() : void
      {
         var _loc1_:TextField = null;
         if(!mcNumberBar)
         {
            _loc1_ = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
            mcNumberBar = new McNumberBar();
            mcNumberBar.addMcItem(createMcButton("btnPrev",mainPanel),"remove");
            mcNumberBar.addMcItem(createMcButton("btnNext",mainPanel),"add");
            mcNumberBar.addTextItem(_loc1_);
            mcNumberBar.newAddEventListener("change",onChange);
         }
         mcNumberBar.setTotalPageUpdate(total,onePageNum);
         mcNumberBar.reset();
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         recordPage = int(param1.data) - 1;
         updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc4_:PetItem = null;
         var _loc5_:int = 0;
         var _loc3_:Object = PetWarProxy.serverData;
         var _loc2_:Object = _loc3_.pet.sysPet[param["id"]];
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc4_ = items[_loc6_];
            _loc4_.getMainPanel().visible = false;
            _loc5_ = getArrayIndex(_loc6_);
            if(_loc5_ < total)
            {
               _loc4_.getMainPanel().visible = true;
               _loc4_.setSysPet(_loc2_);
               _loc4_.setData(datas[_loc5_]);
            }
            _loc6_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         param["entityId"] = param1.data;
         this.newDispatchEvent("event-click",param);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PetItem = null;
         super.dispose();
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = items[_loc2_];
            if(_loc1_)
            {
               _loc1_.dispose();
            }
            _loc2_++;
         }
      }
   }
}

import com.ywxgame.models.manager.PetHorseManager;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.pet.PetBattleLockerAttVo;
import models.vo.pet.PetBattleLockerVo;
import models.vo.pet.PetInfoVo;
import modules.basic.BasicView;
import modules.utils.PetDisplay;
import modules.utils.Unify;

class PetItem extends BasicView
{
   
   private var btnArrow:SimpleButton;
   
   private var txtName:TextField;
   
   private var txtFight:TextField;
   
   private var container:MovieClip;
   
   public var entityId:String;
   
   private var petDisplay:PetDisplay;
   
   private var sysPet:Object;
   
   public function PetItem(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      txtName = this.createTextField(37,153,100,23,"center");
      txtFight = this.createTextField(39,175,97,21,"center",14,16774297,true,8857088);
      this.addItem(txtName);
      this.addItem(txtFight);
      this.addBtnEventByName("btnSure");
      container = this.getMc("container");
      petDisplay = new PetDisplay();
      container.addChild(petDisplay);
   }
   
   public function setSysPet(param1:Object) : void
   {
      this.sysPet = param1;
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:int = 0;
      var _loc4_:int = 0;
      var _loc11_:PetBattleLockerVo = null;
      var _loc5_:int = 0;
      var _loc8_:String = null;
      var _loc6_:PetBattleLockerAttVo = null;
      var _loc2_:Object = null;
      var _loc10_:PetInfoVo = null;
      var _loc9_:Boolean = false;
      if(param1 is PetBattleLockerVo)
      {
         _loc11_ = param1 as PetBattleLockerVo;
         _loc3_ = _loc11_.petId;
         _loc4_ = _loc11_.sex;
         _loc5_ = 1;
         _loc8_ = "1" + _loc5_;
         _loc6_ = Unify.vo(_loc8_,"PetBattleLockerAtt");
         txtName.text = _loc11_.name;
         txtFight.text = "战力:" + _loc6_.fightPower;
         entityId = "";
         _loc2_ = _loc6_.cloneToObject();
         _loc2_.id = _loc11_.petId;
         _loc2_.facadeId = _loc11_.facadeId;
         _loc2_.sex = _loc11_.sex;
         petDisplay.create(PetHorseManager.getIns().getPetInfoVoByData(_loc2_),true);
         _loc9_ = true;
      }
      else
      {
         _loc10_ = param1 as PetInfoVo;
         _loc3_ = _loc10_.configVo.id;
         _loc4_ = _loc10_.petItemVo.sex;
         txtName.text = _loc10_.petItemVo.name;
         txtFight.text = "战力:" + _loc10_.petItemVo.fightPower;
         entityId = _loc10_.petItemVo.entityId;
         petDisplay.create(_loc10_,true);
      }
      this.getMc("iconSys").visible = !entityId;
      var _loc7_:Boolean = false;
      if(this.sysPet)
      {
         if(entityId == this.sysPet.my)
         {
            _loc7_ = true;
         }
      }
      else if(_loc9_)
      {
         _loc7_ = true;
      }
      this.getMc("iconYsz").visible = _loc7_;
      this.getBtn("btnSure").visible = !_loc7_;
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",entityId);
   }
   
   override public function dispose() : void
   {
      super.dispose();
      if(petDisplay)
      {
         petDisplay.dispose();
         petDisplay = null;
      }
   }
}
