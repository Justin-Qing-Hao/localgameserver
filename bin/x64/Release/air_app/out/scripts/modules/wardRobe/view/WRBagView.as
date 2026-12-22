package modules.wardRobe.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.WardRobeManager;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.WardRobeVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicViewNumPageArrow;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class WRBagView extends BasicViewNumPageArrow
   {
      
      private var items:Array;
      
      private var vos:Array;
      
      private var txtExp:TextField;
      
      private var txtNum:TextField;
      
      private var index:int = 0;
      
      public function WRBagView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("panel");
         super.render();
         help = new BasicHelp(mainPanel);
         this.createMcNumberBar(702,488);
         this.createItem();
         this.createText();
         this.updateBag(0);
      }
      
      private function createText() : void
      {
         txtExp = this.createTextField(117,131,222,24,"center",18);
         txtNum = this.createTextAddPanel(this.createTextField(460,493,222,24,"left",16));
         txtNum.name = "txtNum";
         var _loc1_:Object = Unify.vo(101026005);
         help.tip.addDisplayEvent("txtNum",0,_loc1_.describe);
      }
      
      private function createItem() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         items = [];
         onePageNum = 6;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,1,11,431,128);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = param1.data;
         var _loc4_:WardRobeVo = _loc3_.vo as WardRobeVo;
         if(_loc4_ && _loc4_.type != "entranceEffect" && _loc3_.type == 0)
         {
            _loc2_ = BagModelManager.getIns().commonItems.getItemNumById(101026005);
            if(_loc2_ < _loc4_.consume_count)
            {
               alert(0,"道具不足");
               return;
            }
         }
         this.newDispatchEvent("event-click",param1.data,param1.dataType);
      }
      
      public function updateBag(param1:Object) : void
      {
         if(this.items)
         {
            index = int(param1);
            vos = WardRobeManager.getIns().getVosByIndex(index);
            total = vos.length;
            mcNumberBar.setTotalPageUpdate(total,onePageNum);
            mcNumberBar.reset();
            this.updateTxt();
         }
      }
      
      public function setData(param1:Array) : void
      {
         vos = param1;
         total = vos.length;
         mcNumberBar.setTotalPageUpdate(total,onePageNum);
         mcNumberBar.reset();
         this.updateTxt();
      }
      
      public function refreshBag() : void
      {
         updateViewer(recordPage);
         this.updateTxt();
      }
      
      override protected function onChangePage(param1:MoonEvent) : void
      {
         super.onChangePage(param1);
         updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc5_);
            _loc4_ = vos[_loc3_];
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc5_];
               if(_loc4_)
               {
                  _loc2_.visible = true;
                  _loc2_.setData(_loc4_);
               }
            }
            _loc5_++;
         }
      }
      
      public function updateTxt() : void
      {
         var _loc6_:int = 0;
         var _loc5_:Object = null;
         var _loc2_:String = ItemVoManager.getIns().getPropName(101026005);
         var _loc1_:int = BagModelManager.getIns().commonItems.getItemNumById(101026005);
         txtNum.text = _loc2_ + "：" + _loc1_;
         var _loc4_:Array = ["时装收集进度","装备收集进度","翅膀收集进度","称号收集进度","登场特效总数量","收集总数量"];
         var _loc3_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < vos.length)
         {
            _loc5_ = vos[_loc6_];
            if(_loc5_)
            {
               if(WardRobeManager.getIns().hasActiveById(_loc5_.id))
               {
                  _loc3_++;
               }
            }
            _loc6_++;
         }
         if(index == 5)
         {
            txtExp.text = _loc4_[index] + "：" + total;
         }
         else
         {
            txtExp.text = _loc4_[index] + "：" + _loc3_ + "/" + total;
         }
      }
      
      public function getIndex() : int
      {
         return index;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.ywxgame.models.manager.WardRobeManager;
import controllers.ClickRoleHead;
import flash.display.MovieClip;
import flash.text.TextField;
import models.vo.module.EntranceEffectVo;
import models.vo.module.ItemVoManager;
import models.vo.module.TitleVo;
import models.vo.module.WardRobeVo;
import models.vo.players.ItemVo;
import modules.basic.BasicItem;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicItem
{
   
   protected var txtConsume:TextField;
   
   protected var txtConsume2:TextField;

   protected var btn:McMoreButton;
   
   protected var vo:WardRobeVo;
   
   protected var effectVo:EntranceEffectVo;

   protected var isActive:Boolean;
   
   public function Item(param1:String = null)
   {
      super(param1);
      this.mainPanel = this.addMovieClip("item");
      this.propMessage = this.createPropBodyMessage(47,47,1);
      this.txtName = this.createTextField(39,10,80,24,"center",18,16706266,true,6684672);
      this.txtConsume = this.createTextField(17,111,119,20,"center",14);
      this.txtConsume2 = this.createtTitleTextMultiline(12,100,130,60,"",0,14,6233605,false,0,0);
      btn = this.createMcMoreButton("btn");
      btn.buttonmc.addFrameScript(btn.buttonmc.totalFrames - 3,endFrameHandler);
   }
   
   private function get isShowBg() : Boolean
   {
      if(vo.type == "title" || vo.type == "entranceEffect")
      {
         return false;
      }
      return true;
   }

   public function setData(param1:Object) : void
   {
      var _loc3_:Boolean = false;
      var _loc5_:Boolean = false;
      var _loc4_:TitleVo = null;
      vo = param1 as WardRobeVo;
      effectVo = null;
      if(vo.type == "entranceEffect")
      {
         effectVo = Unify.vo(vo.id,"EntranceEffect");
      }
      var _loc2_:PropBody = propMessage.propBodys[0];
      this.txtName.text = vo.name;
      this.removePropBodyAll(propMessage);
      _loc2_.addPropByItemVo(new ItemVo(vo.id,0));
      _loc2_.getPropBg().visible = isShowBg;
      this.addPropBodyEvent(propMessage);
      btn.currentPage = 0;
      isActive = WardRobeManager.getIns().hasActiveById(vo.id);
      this.txtConsume.textColor = 6233605;
      this.txtConsume.text = "";
      this.txtConsume2.text = "";
      propMessage.y = 47;
      if(vo.type == "entranceEffect")
      {
         propMessage.y = 37;
      }
      btn.visible = true;
      if(isActive == true)
      {
         this.txtConsume.text = "已激活";
         this.txtConsume.textColor = 30464;
         _loc3_ = WardRobeManager.getIns().hasPutonById(vo.id);
         if(_loc3_ == false)
         {
            btn.currentPage = 1;
         }
         else
         {
            btn.currentPage = 2;
         }
         if(effectVo && effectVo.isMonthLife)
         {
            this.txtConsume.text = "当月有效";
         }
      }
      else if(effectVo)
      {
         btn.visible = effectVo.openT == 3;
         if(btn.visible)
         {
            this.txtConsume.text = effectVo.describe1;
         }
         else
         {
            this.txtConsume2.htmlText = TipsManager.align("仅供试穿");
         }
      }
      else if(vo.consume_count != -1)
      {
         this.txtConsume.text = "消耗：" + ItemVoManager.getIns().getPropName(vo.consume_subType) + "x" + vo.consume_count;
      }
      else
      {
         _loc5_ = WardRobeManager.getIns().fashionCanActive(vo.id);
         if(_loc5_)
         {
            this.txtConsume.text = "可激活";
         }
      }
      if(vo.type === "title")
      {
         if(vo.name == "VIP")
         {
            _loc4_ = WardRobeManager.getIns().getVipTitle();
            if(_loc4_)
            {
               this.txtName.text = _loc4_.name;
               _loc2_.addPropByItemVo(new ItemVo(_loc4_.id,0));
            }
         }
      }
   }
   
   protected function endFrameHandler() : void
   {
      var _loc1_:MovieClip = btn.buttonmc.putonIcon;
      if(_loc1_ && vo) _loc1_.visible = vo.type != "title";
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc5_:Object = null;
      var _loc6_:String = null;
      var _loc4_:PropBody = param1.currentTarget as PropBody;
      var _loc2_:int = int(vo.id);
      var _loc7_:String = vo.name;
      var _loc3_:Boolean = WardRobeManager.getIns().inBodyWardBore(_loc2_);
      if(_loc4_.prop)
      {
         if(param1.type == "click")
         {
            _loc5_ = {
               "index":ClickRoleHead.index,
               "id":_loc2_,
               "part":vo.wardRobePart
            };
            this.newDispatchEvent("event-click",_loc5_,"TRY_ON");
         }
         else
         {
            _loc6_ = "名称：" + _loc7_ + "\n";
            _loc6_ = _loc6_ + "单击可试穿";
            if(effectVo)
            {
               _loc6_ = effectVo.openT == 3 || isActive ? effectVo.describe2 : vo.name + "\n单击可试穿";
            }
            TipsManager.getIns().showSimple(_loc6_,_loc4_);
         }
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.sendMessage();
   }
   
   private function sendMessage() : void
   {
      this.newDispatchEvent("event-click",{
         "type":btn.currentPage,
         "vo":vo
      });
   }
}
