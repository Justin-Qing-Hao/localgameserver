package modules.gemResolve.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SecretItemResolveVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class ResolveSecretItemView extends BasicView
   {
      
      private var bag:ResolveBagView;
      
      private var propBody:PropBody;
      
      private var txtMoney:TextField;
      
      private var txtTips:TextField;
      
      private var vo:SecretItemResolveVo;
      
      private var mcNumberBar:McNumberBar;
      
      private var totalPage:int = 1;
      
      private var propName:String;
      
      private var propId:int;
      
      public function ResolveSecretItemView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("haloItemPanel");
         super.render();
         propId = 101022041;
         propName = ItemVoManager.getIns().getPropName(propId);
         this.createMcNumberBar();
         bag = new ResolveBagView("RESOLVE_SECRETTEM_MEDIATOR");
         bag.newAddEventListener("event-click",onClick);
         bag.newAddEventListener("change",onChange);
         this.addChild(bag);
         createTitleText(250,501,451,"单击右边的材料可放入分解框中，可选择放入多个。",0);
         txtMoney = createTextField(226,103,99,25,"left",18);
         txtTips = TextManager.createTextMultiline(232,403,271,50,16);
         this.addChild(txtTips);
         propMessage = createPropBodyMessage(331,213,1);
         propBody = propMessage.propBodys[0];
         propBody.addEquipName("材料");
         removeProp();
         updateMoney();
         var _loc1_:String = "VIP " + VipModelManager.getIns().vipVo.id + "\n分解倍率" + VipModelManager.getIns().vipVo.secreResolveBate + "倍";
         help = new BasicHelp(mainPanel);
         help.tip.addDisplayEvent("vipIcon",0,_loc1_);
      }
      
      private function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         var _loc2_:TextField = TextManager.createInputTextField(120,1,44,23,"none",16,16777215);
         var _loc1_:MovieClip = mainPanel["numMc"];
         _loc1_.addChild(_loc2_);
         _loc2_.text = "1";
         mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar.addTextItem(_loc2_);
         mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
         mcNumberBar.newAddEventListener("change",onChangeBar);
      }
      
      private function onChangeBar(param1:MoonEvent) : void
      {
         if(propBody.prop)
         {
            this.updateNum();
         }
      }
      
      public function reset(param1:int) : void
      {
         totalPage = param1;
         mcNumberBar.totalPage = totalPage;
         mcNumberBar.setCurrentPageAndUpdatePage(1);
      }
      
      public function setMaxNumber() : void
      {
         if(propBody.prop)
         {
            mcNumberBar.setCurrentPageAndUpdatePage(totalPage);
            this.updateNum();
         }
      }
      
      public function get currNumber() : int
      {
         return mcNumberBar.currentPage;
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         if(propBody)
         {
            removePBEvent(propBody);
            removeProp();
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         removePBEvent(propBody);
         var _loc2_:ItemVo = param1.data as ItemVo;
         this.reset(int(param1.dataType));
         _loc2_.count = 0;
         if(propBody.prop)
         {
            if(propBody.prop.ID == _loc2_.id)
            {
               updateNum();
            }
            else
            {
               removeProp();
            }
         }
         if(!propBody.prop)
         {
            propBody.addPropByItemVo(_loc2_);
            updateNum();
         }
         addPropBodyEvent(propMessage);
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         super.onMousePropHandler(param1);
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "click")
         {
            removeProp();
            bag.refresh();
         }
      }
      
      private function removeProp() : void
      {
         propBody.removeProp();
         propBody.icon.visible = true;
         txtTips.htmlText = TipsManager.align("请放入材料","center");
         this.reset(1);
      }
      
      private function updateNum() : void
      {
         var _loc5_:Array = null;
         var _loc1_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc4_:* = undefined;
         var _loc2_:String = null;
         propBody.addFenShu("1");
         propBody.icon.visible = false;
         vo = Unify.vo(propBody.prop.ID,"SecretItemResolve") as SecretItemResolveVo;
         if(vo)
         {
            propId = vo.subType;
            propName = ItemVoManager.getIns().getPropName(propId);
            _loc5_ = [vo.count];
            _loc1_ = _loc5_[0] * currNumber;
            _loc6_ = Math.round(_loc5_[0] * (VipModelManager.getIns().vipVo.secreResolveBate - 1)) * currNumber;
            _loc3_ = "分解之后，原材料消失";
            _loc4_ = _loc6_ > 0 ? _loc1_ + "+" + _loc6_ : _loc1_;
            _loc2_ = "获得" + _loc4_ + "个" + propName;
            if(isResolve)
            {
               txtTips.htmlText = TipsManager.align(TipsManager.selectColors([_loc3_,_loc2_],[0,0],true),"center");
               buttonIsGray(this.getBtn("btn_submit"),false);
            }
            else
            {
               txtTips.htmlText = TipsManager.align(Unify.tip(610),"center");
               buttonIsGray(this.getBtn("btn_submit"),true);
            }
         }
         else
         {
            this.removeProp();
            this.alert(0,"该材料不能分解");
         }
         updateMoney();
      }
      
      private function updateMoney() : void
      {
         txtMoney.text = propName + "：" + BagModelManager.getIns().getItemNumById(propId);
      }
      
      public function update() : void
      {
         removeProp();
         bag.update();
         bag.refresh();
         updateMoney();
      }
      
      public function get isResolve() : Boolean
      {
         return true;
      }
      
      public function get data() : Object
      {
         if(propBody.prop == null)
         {
            alert(0,"请先放入材料再分解");
            return null;
         }
         return {
            "itemId":propBody.prop.ID,
            "count":currNumber
         };
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

