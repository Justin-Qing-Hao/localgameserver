package modules.minYearTogether.view
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.GreetCard2Vo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class MYTCardView extends BasicView
   {
      
      private var container:Container;
      
      private var id:int;
      
      public function MYTCardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("cardPanel");
         super.render();
         this.createItem();
         this.createText();
         help = new BasicHelp(mainPanel);
         var _loc1_:String = Unify.tip(1012,DateModelManager.getIns().getFullDateTime(Unify.recordUser.createTime));
         help.displayEvent("btn_help",0,_loc1_);
      }
      
      private function createText() : void
      {
         var _loc1_:TextField = this.createtTitleTextMultiline(253,418,450,70,"",0,16,8989725,true,16776180);
         id = DateModelManager.getIns().getYearNum(Unify.recordUser.createTime);
         var _loc2_:GreetCard2Vo = Unify.vo(id,"GreetCard2");
         _loc1_.text = _loc2_.describe;
      }
      
      private function createItem() : void
      {
         container = new Container(this.moduleName);
         this.addChild(container);
         container.setData({});
         update();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         this.hide("getIcon");
         this.show("btn_getReward");
         if(EveryDaySetting.getIns().greetCard2Cnt > 0)
         {
            this.show("getIcon");
            this.hide("btn_getReward");
         }
      }
      
      public function get param() : Object
      {
         return {"id":id};
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.GreetCard2Vo;
import modules.basic.BasicView;
import modules.basic.BasicViewScroll;
import modules.utils.Unify;

class Container extends BasicViewScroll
{
   
   public function Container(param1:String)
   {
      this.moduleName = param1;
      super();
      createScroll(835,175,568,218);
   }
   
   public function setData(param1:Object) : void
   {
      this.initView();
   }
   
   protected function initView() : void
   {
      var _loc7_:int = 0;
      var _loc6_:GreetCard2Vo = null;
      var _loc3_:Item = null;
      this.removeAll();
      var _loc4_:Array = Unify.vos("GreetCard2");
      Unify.arraySortByParam(_loc4_,"id");
      var _loc2_:Array = [];
      var _loc1_:int = DateModelManager.getIns().getYearNum(Unify.recordUser.createTime);
      var _loc5_:Array = [];
      _loc7_ = 0;
      while(_loc7_ < _loc4_.length)
      {
         _loc6_ = _loc4_[_loc7_];
         if(Unify.getNumberEndNum(_loc6_.id) <= _loc1_)
         {
            _loc5_.push(_loc6_);
         }
         _loc7_++;
      }
      Unify.arraySortByParam(_loc5_,"id",true);
      _loc7_ = 0;
      while(_loc7_ < _loc5_.length)
      {
         _loc6_ = _loc4_[_loc7_];
         _loc3_ = new Item(this.moduleName);
         _loc3_.setData(_loc5_[_loc7_]);
         addItem(_loc3_);
         _loc3_.y = 110 * _loc7_;
         _loc7_++;
      }
   }
}

class Item extends BasicView
{
   
   private var txt:TextField;
   
   private var vo:GreetCard2Vo;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function render() : void
   {
      this.mainPanel = this.addMovieClipAt("cardItem");
      this.mainPanel.stop();
      this.mainPanel.gotoAndStop(Unify.getNumberEndNum(vo.id));
      txt = this.createtTitleTextMultiline(26,18,520,80,"",0,18,16638681,true,8192000);
      txt.htmlText = vo.name + "：" + vo.text;
   }
   
   public function setData(param1:Object) : void
   {
      this.vo = param1 as GreetCard2Vo;
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
