package modules.petWorldCup.view
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.PetHorseManager;
   import flash.display.MovieClip;
   import models.vo.module.ChallengeApplyVo;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.CreateComponent;
   import modules.utils.NumberCom;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class PwcLayoutView extends BasicViewNumPage
   {
      
      private var itemLefts:Array = [];
      
      private var itemRights:Array = [];
      
      private var fightPower:NumberCom;
      
      private var petVos:Array = [];
      
      private var petIds:Array = [];
      
      private var petMaxLevel:int;
      
      private var petFights:Array = [];
      
      public var isDo:Boolean;
      
      public function PwcLayoutView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("layoutPanel");
         super.render();
         var _loc1_:ChallengeApplyVo = ItemVoManager.getIns().getConfigVoById(2,"ChallengeApply") as ChallengeApplyVo;
         petMaxLevel = _loc1_.level;
         fightPower = CreateComponent.getFightNumber(499,495,this);
         fightPower.number = 0;
      }
      
      public function setData(param1:Object) : void
      {
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:PetInfoVo = null;
         var _loc4_:int = 0;
         var _loc2_:String = null;
         onePageNum = 6;
         petFights.length = 0;
         this.removeItem();
         if(petFights.length == 0)
         {
            this.initPet();
            _loc5_ = param1 as Array;
            _loc6_ = 0;
            while(_loc6_ < petVos.length)
            {
               _loc3_ = petVos[_loc6_];
               _loc3_.petItemVo.isPwceam = false;
               _loc6_++;
            }
            _loc4_ = 0;
            while(_loc4_ < _loc5_.length)
            {
               _loc2_ = _loc5_[_loc4_];
               _loc6_ = 0;
               while(_loc6_ < petVos.length)
               {
                  _loc3_ = petVos[_loc6_];
                  if(_loc2_ == _loc3_.petItemVo.entityId)
                  {
                     _loc3_.petItemVo.isPwceam = true;
                     petFights.push(_loc3_);
                  }
                  _loc6_++;
               }
               _loc4_++;
            }
            this.createItem();
         }
      }
      
      private function initPet() : void
      {
         var _loc1_:IIterator = null;
         if(petVos.length == 0)
         {
            _loc1_ = PetHorseManager.getIns().iterator;
            _loc1_.reset();
            while(_loc1_.hasNext())
            {
               petVos.push(_loc1_.next());
            }
            Unify.arraySortByParam(petVos,"fightPower",true);
         }
      }
      
      private function removeItem() : void
      {
         var _loc1_:ItemLeft = null;
         var _loc2_:int = 0;
         if(itemLefts.length > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < onePageNum)
            {
               _loc1_ = itemLefts[_loc2_];
               _loc1_.removeFromParent(true);
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < 3)
            {
               _loc1_ = itemRights[_loc2_];
               _loc1_.removeFromParent(true);
               _loc2_++;
            }
            itemLefts.length = 0;
            itemRights.length = 0;
         }
      }
      
      private function createItem() : void
      {
         var _loc3_:ItemLeft = null;
         var _loc4_:int = 0;
         var _loc2_:MovieClip = null;
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = new ItemLeft(getMovieClip("layoutItem"));
            _loc3_.petMaxLevel = petMaxLevel;
            _loc3_.newAddEventListener("event-click",onClick);
            itemLefts.push(_loc3_);
            this.addChild(_loc3_);
            _loc4_++;
         }
         Unify.displayRank(itemLefts,1,1,1,120,65);
         createNumPageBar(PetHorseManager.getIns().petNumber,230,515);
         _loc4_ = 1;
         while(_loc4_ <= 3)
         {
            _loc2_ = mainPanel["p" + _loc4_];
            _loc3_ = new ItemRight(_loc2_);
            _loc3_.name = "right";
            _loc3_.newAddEventListener("event-click",onClick);
            itemRights.push(_loc3_);
            _loc4_++;
         }
         var _loc1_:Array = petFights;
         _loc4_ = 0;
         while(_loc4_ < _loc1_.length)
         {
            if(_loc1_[_loc4_])
            {
               _loc3_ = itemRights[_loc4_];
               _loc3_.setUpDown(_loc1_[_loc4_],true);
            }
            _loc4_++;
         }
         this.setFightPower();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Array = null;
         isDo = true;
         var _loc4_:ItemLeft = param1.currentTarget as ItemLeft;
         if(_loc4_.name == "right")
         {
            _loc2_ = false;
            _loc3_ = itemLefts;
         }
         else
         {
            if(checkMax)
            {
               alert(0,"上阵数量已满");
               return;
            }
            _loc2_ = true;
            _loc3_ = itemRights;
         }
         setUpDown(_loc3_,_loc4_.petVo,_loc2_);
         _loc4_.setUpDown(_loc4_.petVo,_loc2_);
         setFightPower();
      }
      
      protected function get checkMax() : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:ItemLeft = null;
         var _loc2_:int = 0;
         var _loc1_:int = int(itemRights.length);
         _loc4_ = 0;
         while(_loc4_ < _loc1_)
         {
            _loc3_ = itemRights[_loc4_];
            if(_loc3_.isPwceam)
            {
               _loc2_++;
            }
            _loc4_++;
         }
         return _loc2_ == _loc1_;
      }
      
      protected function setFightPower() : void
      {
         var _loc4_:int = 0;
         var _loc2_:ItemLeft = null;
         var _loc1_:int = int(itemRights.length);
         var _loc3_:int = 0;
         petIds.length = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc1_)
         {
            _loc2_ = itemRights[_loc4_];
            if(_loc2_.isPwceam)
            {
               _loc3_ += _loc2_.petVo.petItemVo.fightPower;
               petIds.push(_loc2_.petVo.petItemVo.entityId);
            }
            _loc4_++;
         }
         fightPower.number = _loc3_;
      }
      
      protected function setUpDown(param1:Array, param2:PetInfoVo, param3:Boolean) : void
      {
         var _loc5_:int = 0;
         var _loc4_:ItemLeft = null;
         PetHorseManager.getIns().getPetItemVoByEntityId(param2.petItemVo.entityId).isPwceam = param3;
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            _loc4_ = param1[_loc5_];
            if(param3 && !_loc4_.isPwceam || _loc4_.petVo.petItemVo.entityId == param2.petItemVo.entityId)
            {
               _loc4_.setUpDown(param2,param3);
               break;
            }
            _loc5_++;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:ItemLeft = null;
         Unify.hide(itemLefts);
         _loc4_ = 0;
         while(_loc4_ < itemLefts.length)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = itemLefts[_loc4_];
               _loc2_.setData(petVos[_loc3_]);
               _loc2_.visible = true;
            }
            _loc4_++;
         }
      }
      
      public function get param() : Array
      {
         return petIds;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemLeft = null;
         if(itemLefts)
         {
            _loc2_ = 0;
            while(_loc2_ < itemLefts.length)
            {
               _loc1_ = itemLefts[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onClick);
               _loc1_.removeFromParent(true);
               _loc2_++;
            }
            _loc2_ = 0;
            while(_loc2_ < itemRights.length)
            {
               _loc1_ = itemRights[_loc2_];
               _loc1_.newRemoveEventListener("event-click",onClick);
               _loc1_.removeFromParent(true);
               _loc2_++;
            }
            itemLefts = null;
            itemRights = null;
         }
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import models.vo.pet.PetInfoVo;
import modules.basic.BasicListItem;
import modules.utils.PetDisplay;

class ItemLeft extends BasicListItem
{
   
   protected var icon:MovieClip;
   
   protected var container:MovieClip;
   
   protected var btn:SimpleButton;
   
   protected var petInfoVo:PetInfoVo;
   
   public var isPwceam:Boolean;
   
   public var petMaxLevel:int;
   
   public function ItemLeft(param1:MovieClip)
   {
      super(null,0,0,null);
      this.mainPanel = param1;
      this.initView();
   }
   
   protected function initView() : void
   {
      this.addChild(mainPanel);
      txtName = this.createTextField(69,12,122,25,"left",18);
      txtFight = this.createTextField(69,39,94,21,"left",14);
      txtLevel = this.createTextField(12,43,18,18,"center",12,16777215);
      this.setSave();
      icon.visible = false;
   }
   
   protected function setSave() : void
   {
      btn = mainPanel["btn"];
      icon = mainPanel["icon"];
      container = mainPanel["container"];
      btn.addEventListener("click",onClick);
      mainPanel.addChild(btn);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click");
   }
   
   protected function setStatus() : void
   {
      icon.visible = isPwceam;
      btn.visible = !isPwceam;
   }
   
   override public function setData(param1:Object) : void
   {
      petInfoVo = param1 as PetInfoVo;
      txtName.text = petInfoVo.petItemVo.petName;
      txtLevel.text = petInfoVo.petItemVo.level + "";
      txtFight.text = "战力：" + petInfoVo.petItemVo.fightPower + "";
      container.removeChildren();
      getPetHeadByRid(container,petInfoVo.resourceId);
      isPwceam = petInfoVo.petItemVo.isPwceam;
      this.setStatus();
   }
   
   public function setUpDown(param1:PetInfoVo, param2:Boolean) : void
   {
      this.isPwceam = param2;
      petInfoVo.petItemVo.isPwceam = param2;
      this.setStatus();
   }
   
   public function get petVo() : PetInfoVo
   {
      return petInfoVo;
   }
   
   override public function dispose() : void
   {
      if(btn)
      {
         btn.removeEventListener("click",onClick);
      }
   }
}

class ItemRight extends ItemLeft
{
   
   private var petDisplay:PetDisplay;
   
   public function ItemRight(param1:MovieClip)
   {
      super(param1);
   }
   
   override protected function initView() : void
   {
      txtName = this.createTextField(38,0,123,25);
      mainPanel.addChild(txtName);
      this.setSave();
      icon.gotoAndStop(mainPanel.name.substr(1));
      btn.visible = false;
      petDisplay = new PetDisplay();
      container.addChild(petDisplay);
   }
   
   override public function setUpDown(param1:PetInfoVo, param2:Boolean) : void
   {
      this.isPwceam = param2;
      petInfoVo = param1;
      btn.visible = param2;
      if(param2)
      {
         txtName.text = petInfoVo.petItemVo.petName;
         createRole();
      }
      else
      {
         txtName.text = "";
         petDisplay.removePet();
      }
   }
   
   private function createRole() : void
   {
      petDisplay.create(petVo,true);
   }
   
   override public function dispose() : void
   {
      if(petDisplay)
      {
         petDisplay.dispose();
         petDisplay = null;
         mainPanel.removeChild(txtName);
         txtName = null;
      }
      super.dispose();
   }
}
