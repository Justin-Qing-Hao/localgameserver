package modules.yuanXiao.controller
{
   import controllers.ModuleCommand;
   import modules.arena.model.ArenaProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShowResultCmd extends ModuleCommand
   {
      
      public function ShowResultCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ArenaProxy = facade.retrieveProxy("ArenaProxy") as ArenaProxy;
         var _loc3_:Object = param1.getBody();
         var _loc4_:View = new View("yuanXiao");
         addChild(_loc4_);
         _loc4_.setData(_loc3_);
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ItemVoManager;
import models.vo.module.YuanXiaoGuessVo;
import modules.basic.BasicView;
import modules.utils.time.TimeAbstract;
import modules.utils.time.TimeFactory;

class View extends BasicView
{
   
   private var txtScore:TextField;
   
   private var txtRight:TextField;
   
   public function View(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClip("showPanel");
      txtScore = createTextField(408,304,122,27,"center",20);
      txtRight = createTextField(385,332,128,27,"center",20,16711680);
      mainPanel.addChild(txtScore);
      mainPanel.addChild(txtRight);
      this.addEventListener("click",onClick);
      var _loc1_:TimeAbstract = TimeFactory.getIns().createTime(moduleName) as TimeAbstract;
      _loc1_.setTimeStart(3);
      _loc1_.addEventListener("complete",removeMyself);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.removeEventListener("click",onClick);
      removeMyself();
   }
   
   protected function removeMyself(param1:* = null) : void
   {
      TimeFactory.getIns().removeTime(moduleName);
      this.removeFromParent(true);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:YuanXiaoGuessVo = null;
      var _loc2_:MovieClip = mainPanel["title"];
      _loc2_.gotoAndStop(param1.answer == 0 ? 1 : 2);
      txtScore.text = "元宵积分+" + param1.give[0].count;
      if(param1.answer != 0)
      {
         _loc3_ = ItemVoManager.getIns().getConfigVoById(param1.questId,"YuanXiaoGuess") as YuanXiaoGuessVo;
         txtRight.text = "正确答案：" + _loc3_.answer.split(";")[0];
      }
   }
}
