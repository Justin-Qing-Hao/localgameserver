package modules.halo.view
{
   import models.vo.module.HaloVo;
   import modules.basic.BasicViewNumPage;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class HaloFacadeView extends BasicViewNumPage
   {
      
      private var haloVo:HaloVo;
      
      private var items:Array = [];
      
      private var recordNum:int = -1;
      
      public function HaloFacadeView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         mainPanel = addMovieClipAt("facadePanel");
         super.render();
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,1,5,5,561,320);
         this.update();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.recordNum = recordPage;
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function updateData(param1:Object) : void
      {
         haloVo = param1 as HaloVo;
         this.update();
      }
      
      public function update() : void
      {
         if(mainPanel && haloVo)
         {
            onePageNum = 2;
            createNumPageBar(haloVo.facadeId.length,700,503);
            if(this.recordNum >= 0)
            {
               if(numPagebar)
               {
                  numPagebar.tabbarIndex = recordNum;
                  recordNum = -1;
               }
            }
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Item = null;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc3_ = getArrayIndex(_loc4_);
            if(_loc3_ < total)
            {
               _loc2_ = items[_loc4_];
               _loc2_.visible = true;
               _loc2_.setData(haloVo.facadeId[_loc3_],haloVo);
            }
            _loc4_++;
         }
      }
   }
}

import com.ywxgame.models.manager.EventManager;
import com.ywxgame.models.manager.HaloManager;
import flash.display.Sprite;
import flash.text.TextField;
import models.vo.module.HaloFacadeVo;
import models.vo.module.HaloVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.AttributeValue;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import org.moon.TextManager;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtAttr:TextField;
   
   private var txtCons:TextField;
   
   private var btn:McMoreButton;
   
   private var haloFacadeVo:HaloFacadeVo;
   
   private var haloData:Object;
   
   private var haloVo:HaloVo;
   
   private var red:Sprite;
   
   public function Item(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("facadeItem");
      txtName = this.createtTitleTextMultiline(7,3,25,70,"",0,14,16775342,true);
      txtAttr = this.createtTitleTextMultiline(93,13,83,75,"",0,14,11945216);
      txtCons = this.createTextField(178,18,72,21,"center",14);
      btn = this.createMcMoreButton("btn");
      this.propMessage = this.createPropBodyMessage(31,14);
      red = Unify.redSprite;
      red.visible = false;
      btn.buttonmc.addChild(red);
   }
   
   public function update() : void
   {
      var _loc1_:Boolean = HaloManager.getIns().haloFcadeActiveById(haloVo.id,haloFacadeVo.id);
      red.visible = _loc1_;
   }
   
   public function setData(param1:Number, param2:HaloVo) : void
   {
      var _loc5_:int = 0;
      var _loc4_:ItemVo = null;
      this.haloVo = param2;
      haloFacadeVo = Unify.vo(param1,"HaloFacade");
      txtName.htmlText = TextManager.line(haloFacadeVo.name,-2);
      var _loc3_:Array = AttributeValue.getNameValuesByObject(haloFacadeVo);
      txtAttr.text = "";
      _loc5_ = 0;
      while(_loc5_ < _loc3_.length)
      {
         txtAttr.appendText(_loc3_[_loc5_] + "\n");
         _loc5_++;
      }
      if(_loc3_.length == 0)
      {
         txtAttr.text = "\n默认外观";
      }
      param1 = Number(haloFacadeVo.consume_subType);
      this.removePropBodyAll(propMessage);
      if(param1 > 0)
      {
         txtCons.text = Unify.vo(param1,"Prop").name + "x1";
         _loc4_ = new ItemVo(haloFacadeVo.resourceId,0);
         propMessage.propBodys[0].addPropByItemVo(_loc4_);
      }
      else
      {
         _loc4_ = new ItemVo(param2.id,0);
         propMessage.propBodys[0].addPropByItemVo(_loc4_);
      }
      this.addPropBodyEvent(propMessage);
      haloData = HaloManager.getIns().getActiveHalo(param2.id);
      setButtonY(0);
      if(haloData)
      {
         _loc4_ = new ItemVo();
         _loc4_.buildFromObject(haloData);
         if(_loc4_.haloFacade == haloFacadeVo.id)
         {
            btn.gotoStop(7,true);
            setButtonY(1);
         }
         else if(_loc4_.facades[haloFacadeVo.id])
         {
            btn.gotoBtn(1);
            setButtonY(1);
         }
         else
         {
            btn.gotoBtn(0);
            setButtonY(0);
         }
      }
      else if(param2.initFacadeIdID == haloFacadeVo.id)
      {
         btn.gotoStop(7,true);
         setButtonY(1);
      }
      else
      {
         btn.gotoBtn(0);
         setButtonY(0);
      }
      this.update();
   }
   
   protected function setButtonY(param1:int) : void
   {
      if(param1 == 0)
      {
         btn.buttonmc.y = 39;
      }
      else
      {
         btn.buttonmc.y = 29;
         txtCons.text = "";
      }
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop)
      {
         if(param1.type == "mouseOver")
         {
            TipsManager.getIns().showSimpleById(934,_loc2_);
         }
         else if(param1.type == "click")
         {
            EventManager.emit("UPDATE_HALO_FACADE",haloFacadeVo.id);
         }
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:String = null;
      if(btn.currentPage == 0)
      {
         if(haloData == null)
         {
            _loc2_ = Unify.vo(haloFacadeVo.haloId,"Halo").name;
            this.alert(0,_loc2_ + "未激活");
            return;
         }
      }
      this.newDispatchEvent("event-click",{
         "type":btn.currentPage,
         "facadeId":haloFacadeVo.id
      });
   }
}
