package modules.game45.controller
{
   import com.ywxgame.controller.BasicUICommand;
   import models.vo.module.DragonTreasureGuessVo;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ShowWinLoseCmd extends BasicUICommand
   {
      
      public static var vo:DragonTreasureGuessVo;
      
      public static var moduleName:String = "game45";
      
      private var data:Object;
      
      public function ShowWinLoseCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         data = param1.getBody();
         this.updateSaveData(data);
         this.createView();
      }
      
      private function createView() : void
      {
         var _loc1_:Item = new Item();
         _loc1_.setData(data);
         this.addChild(_loc1_);
      }
      
      override public function updateSaveData(param1:Object) : void
      {
         if(param1.hasOwnProperty("consume"))
         {
            facade.sendNotification("CMD_CONSUME_ITEM",param1);
         }
         if(param1.hasOwnProperty("give"))
         {
            facade.sendNotification("CMD_GIVE_ITEM",param1);
         }
      }
   }
}

import com.greensock.TweenLite;
import flash.events.MouseEvent;
import flash.text.TextField;
import flash.utils.clearTimeout;
import flash.utils.setTimeout;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.game45.controller.ShowWinLoseCmd;

class Item extends BasicView
{
   
   private var txt:TextField;
   
   protected var timeId:Number;
   
   public function Item()
   {
      super();
      this.moduleName = ShowWinLoseCmd.moduleName;
      this.mainPanel = this.addMovieClip("showPanel");
      this.propMessage = this.createPropBodyMessage(444,333,1);
      txt = this.createTextField(385,300,168,28,"center",20,16711680);
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:Object = param1.give[0];
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc3_.id,_loc3_.count));
      var _loc2_:Boolean = param1.answer == 0 ? true : false;
      this.getMc("title").gotoAndStop(_loc2_ ? 1 : 2);
      txt.text = "";
      if(!_loc2_)
      {
         txt.text = "正确答案：" + ShowWinLoseCmd.vo.answer[0];
      }
      setTimeout(this.onClose,2000);
   }
   
   protected function createTimeEvent() : void
   {
      timeId = setTimeout((function():*
      {
         var close:Function;
         return close = function():void
         {
            TweenLite.to(mainPanel,0.5,{
               "alpha":0,
               "onComplete":(function():*
               {
                  var onCom:Function;
                  return onCom = function():void
                  {
                     onClose();
                  };
               })()
            });
         };
      })(),1500);
      mainPanel.addEventListener("click",onClose);
   }
   
   protected function onClose(param1:MouseEvent = null) : void
   {
      this.remove();
   }
   
   protected function remove() : void
   {
      mainPanel.removeEventListener("click",onClose);
      clearTimeout(timeId);
      this.removeFromParent(true);
   }
}
