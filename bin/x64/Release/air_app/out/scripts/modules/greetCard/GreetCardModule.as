package modules.greetCard
{
   import com.ywxgame.models.manager.EveryDaySetting;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.GreetCard2Vo;
   import modules.BasicModule;
   import modules.basic.BasicHelp;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class GreetCardModule extends BasicModule
   {
      
      private var container:Container;
      
      private var txtTime:TextField;
      
      private var id:int;
      
      public function GreetCardModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("mainPanel");
         super.render();
         this.createItem();
         this.createText();
         help = new BasicHelp(mainPanel);
         var _loc1_:String = Unify.tip(1012,DateModelManager.getIns().getFullDateTime(Unify.recordUser.createTime));
         help.displayEvent("btn_help",0,_loc1_);
         this.hide("btn_update");
      }
      
      private function createText() : void
      {
         this.txtTime = this.createtTitleTextMultiline(212,456,450,70,"",0,16,7733259,true,16777215);
         this.createTitleText(340,530,250,"",1011,"center",16,16777215);
         id = DateModelManager.getIns().getYearNum(Unify.recordUser.createTime);
         var _loc1_:GreetCard2Vo = Unify.vo(id,"GreetCard2");
         this.txtTime.text = _loc1_.describe;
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
      createScroll(760,169,530,276);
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
         _loc3_.y = 95 * _loc7_;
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
      this.mainPanel = this.addMovieClipAt("itemPanel");
      this.mainPanel.stop();
      this.mainPanel.gotoAndStop(Unify.getNumberEndNum(vo.id));
      txt = this.createtTitleTextMultiline(29,8,456,80,"",0,18,16638681,true,8192000);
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
