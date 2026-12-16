package modules.gemResolve.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.GemResolveVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class ResolveGemView extends BasicView
   {
      
      private var bag:ResolveBagView;
      
      private var propBody:PropBody;
      
      private var txtMoney:TextField;
      
      private var txtTips:TextField;
      
      private var vo:GemResolveVo;
      
      private var mcNumberBar:McNumberBar;
      
      private var totalPage:int = 1;
      
      public function ResolveGemView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("gemPanel");
         super.render();
         this.createMcNumberBar();
         bag = new ResolveBagView();
         bag.newAddEventListener("event-click",onClick);
         bag.newAddEventListener("change",onChange);
         this.addChild(bag);
         createTitleText(250,501,451,"单击右边的宝石可放入分解框中，可选择放入多个。",0);
         txtMoney = createTextField(226,103,99,25,"left",18);
         txtTips = TextManager.createTextMultiline(232,390,271,50,16);
         this.addChild(txtTips);
         propMessage = createPropBodyMessage(331,213,1);
         propBody = propMessage.propBodys[0];
         propBody.addEquipName("宝石");
         removeProp();
         updateMoney();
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
      
      public function get currNumber() : int
      {
         return mcNumberBar.currentPage;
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
         txtTips.htmlText = TipsManager.align("请放入宝石","center");
         this.reset(1);
      }
      
      private function updateNum() : void
      {
         propBody.addFenShu("1");
         propBody.icon.visible = false;
         vo = ItemVoManager.getIns().getConfigVoById(propBody.prop.ID,"GemResolve") as GemResolveVo;
         var _loc4_:Array = vo.num.split(";");
         var _loc2_:int = currNumber;
         var _loc1_:int = _loc4_[0] * _loc2_;
         var _loc5_:int = _loc4_[1] * _loc2_;
         var _loc3_:String = Unify.tip(1110,[_loc2_,propBody.prop.Name,_loc1_ + "-" + _loc5_]);
         if(isResolve)
         {
            txtTips.htmlText = TipsManager.align(TipsManager.selectColors([_loc3_],[0],true),"center");
            buttonIsGray(this.getBtn("btn_submit"),false);
         }
         else
         {
            txtTips.htmlText = TipsManager.align(Unify.tip(610),"center");
            buttonIsGray(this.getBtn("btn_submit"),true);
         }
      }
      
      private function updateMoney() : void
      {
         txtMoney.text = "宝石结晶：" + BagModelManager.getIns().getUseItemNumById(101026001);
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
         return vo.isResolve == 1;
      }
      
      public function get data() : Object
      {
         if(propBody.prop == null)
         {
            alert(0,"请先放入宝石再分解");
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

