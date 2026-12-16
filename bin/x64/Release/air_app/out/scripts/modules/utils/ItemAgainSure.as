package modules.utils
{
   import com.ywxgame.face.IData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import org.moon.TextManager;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.utils.Scale9Image;
   
   public class ItemAgainSure extends BasicView implements IData
   {
      
      public var background:Scale9Image;
      
      public var btnSure:McButton;
      
      public var btnCancel:McButton;
      
      public var txt:TextField;
      
      public var param:Object;
      
      public function ItemAgainSure()
      {
         super();
         this.moduleName = "material";
         this.addChild(BasicUI.getRect(940,590,0,0,0,0.5));
         background = MaterialManager.getIns().getScale9Image("warn_background_2");
         background.scale9Grid = new Rectangle(45,30,1,1);
         this.setBgSize(440,200);
         this.addChild(background);
         btnSure = createMcButton(null,null,"warn_button_sure");
         btnCancel = createMcButton(null,null,"warn_button_cancel");
         this.addChild(btnSure.buttonmc);
         this.addChild(btnCancel.buttonmc);
         Unify.displayRank([btnSure.buttonmc,btnCancel.buttonmc],2,130,0,background.x + 50,background.y + background.height * 4 / 6);
         propMessage = createPropBodyMessage(background.x + 30,background.height + 40);
         txt = TextManager.createTextMultiline(background.x + 95,background.height + 40,340,100,16);
         this.addChild(txt);
      }
      
      public function setData(param1:Object) : void
      {
         txt.text = String(param1.tips);
         var _loc3_:ItemVo = new ItemVo();
         var _loc2_:int = int(param1.count || 0);
         _loc3_.setItemIdNum(param1.itemId,_loc2_);
         propMessage.propBodys[0].addPropByItemVo(_loc3_);
         addPropBodyEvent(propMessage);
      }
      
      public function setBgSize(param1:int, param2:int) : void
      {
         background.width = param1;
         background.height = param2;
         background.x = 940 - background.width >> 1;
         background.y = 590 - background.height >> 1;
      }
      
      public function setBtnPos(param1:Point, param2:Point) : void
      {
         btnSure.buttonmc.x = param1.x;
         btnSure.buttonmc.y = param1.y;
         btnCancel.buttonmc.x = param2.x;
         btnCancel.buttonmc.y = param2.y;
      }
      
      public function hideProp() : void
      {
         propMessage.visible = false;
      }
      
      override protected function addMcBtnEvent(param1:McButton) : void
      {
         param1.addEvent();
         param1.isButtonModel = true;
         param1.newAddEventListener("event-up",onMoonHandler);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.currentTarget == btnSure);
      }
      
      override public function dispose() : void
      {
         removePropBodyAll(propMessage);
         propMessage.removeFromParent(true);
         propMessage = null;
         removeMcBtnEvent(btnSure);
         removeMcBtnEvent(btnCancel);
         btnSure.removeFromParent(true);
         btnCancel.removeFromParent(true);
      }
   }
}

