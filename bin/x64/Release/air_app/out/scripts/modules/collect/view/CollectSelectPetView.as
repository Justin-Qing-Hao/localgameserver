package modules.collect.view
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.CollectManager;
   import com.ywxgame.models.manager.PetHorseManager;
   import com.ywxgame.models.vo.CollectServerVo;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.CollectVo;
   import models.vo.pet.PetInfoVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class CollectSelectPetView extends BasicViewNumPage
   {
      
      private var tabbarTime:McTabBar;
      
      private var itemLefts:Array = [];
      
      private var currPet:ItemRight;
      
      private var petVos:Array = [];
      
      private var propBody:PropBody;
      
      private var txtTips:TextField;
      
      private var txtEnd:TextField;
      
      public var collectId:int;
      
      public var entityId:String;
      
      public function CollectSelectPetView()
      {
         super();
      }
      
      public function get gear() : int
      {
         return tabbarTime.tabbarIndex;
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("petPanel");
         super.render();
         this.createTitleText(531,88,162,"请选择灵宠采集时间",0,"center",16,13395456);
         txtEnd = this.createTitleText(531,142,162,"采集结束可获得",0,"center",16,13395456);
         this.txtTips = TextManager.createTextMultiline(459,445,310,50,16);
         this.addChild(this.txtTips);
         this.propMessage = this.createPropBodyMessage(578,167);
         this.propBody = this.propMessage.propBodys[0];
         this.currPet = new ItemRight(this.getMc("itemRight"));
         this.createTabbar();
         this.initPet();
         this.createItem();
         this.help = new BasicHelp(this.mainPanel);
         this.help.setHelpTipId(597);
      }
      
      private function createTabbar() : void
      {
         var _loc5_:int = 0;
         var _loc4_:TextField = null;
         tabbarTime = this.getMcTabBar(["b1","b2","b3"]);
         tabbarTime.tabbarIndex = 0;
         var _loc3_:Array = [getMc("b1"),getMc("b2"),getMc("b3")];
         var _loc2_:Array = ["3小时","6小时","12小时"];
         var _loc6_:Array = [97,52,0];
         var _loc1_:int = int(_loc3_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc1_)
         {
            _loc3_[_loc5_].visible = false;
            _loc4_ = this.createTextField(24,1,52,23);
            _loc4_.text = _loc2_[_loc5_];
            _loc3_[_loc5_].addChild(_loc4_);
            _loc5_++;
         }
         _loc1_ = VipModelManager.getIns().vipVo.collectGear;
         _loc5_ = 0;
         while(_loc5_ <= _loc1_)
         {
            _loc3_[_loc5_].visible = true;
            _loc3_[_loc5_].x += _loc6_[_loc1_];
            _loc5_++;
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.updateTips();
      }
      
      private function initPet() : void
      {
         var _loc1_:IIterator = PetHorseManager.getIns().iterator;
         _loc1_.reset();
         while(_loc1_.hasNext())
         {
            petVos.push(_loc1_.next());
         }
         Unify.arraySortByParam(petVos,"fightPower",true);
      }
      
      private function addProp(param1:Number) : void
      {
         this.collectId = param1;
         this.removePropBodyAll(propMessage);
         propBody.addPropByItemVo(new ItemVo(param1,0));
         this.addPropBodyEvent(propMessage);
         txtEnd.htmlText = Unify.tip(609,Unify.vo(param1,"Collect").propTypeName);
      }
      
      public function setDataNew(param1:Object) : void
      {
         this.addProp(Number(param1));
         this.tabbarTime.tabbarIndex = 0;
         this.currPet.removeData();
         this.entityId = null;
         this.setItemLeft();
         this.updateTips();
      }
      
      public function setDataOld(param1:Object) : void
      {
         var _loc3_:CollectServerVo = new CollectServerVo();
         _loc3_.buildFromObject(CollectManager.getIns().collectData[param1]);
         this.setDataNew(_loc3_.collectId);
         this.tabbarTime.tabbarIndex = _loc3_.gear;
         var _loc2_:PetInfoVo = PetHorseManager.getIns().getPetInfoVoByEntityId(_loc3_.petEntityId);
         currPet.setUpDown(_loc2_,true);
         this.entityId = _loc3_.petEntityId;
         this.setItemLeft();
         this.updateTips();
      }
      
      private function createItem() : void
      {
         var _loc1_:ItemLeft = null;
         var _loc2_:int = 0;
         onePageNum = 6;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new ItemLeft(getMovieClip("layoutItem"));
            _loc1_.newAddEventListener("event-click",onClick);
            itemLefts.push(_loc1_);
            this.addChild(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(itemLefts,1,1,1,138,77);
         createNumPageBar(PetHorseManager.getIns().petNumber,245,514);
         setItemLeft();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:ItemLeft = param1.currentTarget as ItemLeft;
         var _loc3_:Boolean = true;
         this.entityId = _loc2_.petVo.petItemVo.entityId;
         setItemLeft();
         currPet.setUpDown(_loc2_.petVo,true);
         _loc2_.setUpDown(_loc2_.petVo,true);
         updateTips();
      }
      
      private function updateTips() : void
      {
         var _loc6_:CollectVo = null;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc1_:Array = null;
         var _loc7_:String = null;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:String = null;
         this.txtTips.text = "";
         this.propBody.addFenShu("");
         if(currPet.petVo)
         {
            _loc6_ = Unify.vo(propBody.prop.ID,"Collect") as CollectVo;
            _loc5_ = int(currPet.petVo.configVo.collectGood);
            _loc8_ = _loc5_ == _loc6_.propType ? 1 : 0;
            _loc1_ = _loc6_.getArray(currPet.petVo.petItemVo.level);
            _loc7_ = _loc1_[0];
            _loc2_ = int(_loc1_[1]);
            _loc4_ = (1 + _loc2_ + _loc8_) * int(_loc6_.basisCollect.split(";")[tabbarTime.tabbarIndex]);
            this.propBody.addFenShu("" + _loc4_);
            _loc3_ = Unify.tip(599).split(";")[_loc5_ - 1002];
            this.txtTips.text = Unify.tip(598,[_loc7_,_loc2_ * 100 + "%"]) + "\n";
            this.txtTips.appendText(_loc3_);
         }
      }
      
      public function setItemLeft() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ItemLeft = null;
         var _loc2_:Boolean = false;
         _loc3_ = 0;
         while(_loc3_ < itemLefts.length)
         {
            _loc1_ = itemLefts[_loc3_];
            if(_loc1_.petVo)
            {
               _loc2_ = CollectManager.getIns().checkPet(_loc1_.petVo.petItemVo.entityId);
               _loc1_.setUpDown(null,_loc2_);
            }
            _loc3_++;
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
         setItemLeft();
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
            itemLefts = null;
         }
         if(this.currPet)
         {
            this.currPet.removeData();
         }
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.pet.PetInfoVo;
import modules.basic.BasicListItem;
import modules.utils.PetDisplay;
import modules.utils.Unify;

class ItemLeft extends BasicListItem
{
   
   protected var icon:MovieClip;
   
   protected var container:MovieClip;
   
   protected var btn:SimpleButton;
   
   protected var petInfoVo:PetInfoVo;
   
   public var isCollect:Boolean;
   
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
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click");
   }
   
   protected function setStatus() : void
   {
      icon.visible = isCollect;
      btn.visible = !isCollect;
   }
   
   override public function setData(param1:Object) : void
   {
      petInfoVo = param1 as PetInfoVo;
      txtName.text = petInfoVo.petItemVo.petName;
      txtLevel.text = petInfoVo.petItemVo.level + "";
      txtFight.text = "战力:" + petInfoVo.petItemVo.fightPower + "";
      container.removeChildren();
      getPetHeadByRid(container,petInfoVo.resourceId);
      this.setStatus();
   }
   
   public function setUpDown(param1:PetInfoVo, param2:Boolean) : void
   {
      this.isCollect = param2;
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
   
   private var txtLevel:TextField;
   
   public function ItemRight(param1:MovieClip)
   {
      super(param1);
   }
   
   override protected function initView() : void
   {
      txtName = this.createTextField(82,0,82,25,"center",18);
      mainPanel.addChild(txtName);
      txtLevel = this.createTextField(98,177,58,25,"center",18,16776960,true,6233605);
      mainPanel.addChild(txtLevel);
      container = mainPanel["container"];
      petDisplay = new PetDisplay();
      container.addChild(petDisplay);
   }
   
   override public function setUpDown(param1:PetInfoVo, param2:Boolean) : void
   {
      this.isCollect = param2;
      petInfoVo = param1;
      if(param2)
      {
         txtName.text = petInfoVo.petItemVo.petName;
         txtLevel.text = Unify.getLevelFormat(petInfoVo.petItemVo.level);
         createRole();
      }
      else
      {
         this.removeData();
      }
   }
   
   public function removeData() : void
   {
      petInfoVo = null;
      txtName.text = "";
      txtLevel.text = "";
      petDisplay.removePet();
   }
   
   private function createRole() : void
   {
      petDisplay.create(petInfoVo,true);
   }
   
   public function get hasPet() : Boolean
   {
      return petInfoVo != null;
   }
}
