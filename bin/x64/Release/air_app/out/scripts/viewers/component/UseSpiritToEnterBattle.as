package viewers.component
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.frame.ApplicationFacade;
   import flash.display.MovieClip;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.managers.CommandModelManager;
   import models.managers.ModelManager;
   import models.managers.UserModelManager;
   import org.moon.TextManager;
   import org.moon.utils.Scale9Image;
   import org.puremvc.as3.interfaces.IMediator;
   import viewers.container.BattleMapBase;
   
   public class UseSpiritToEnterBattle extends Sprite implements IDelete
   {
      
      private var _txt:TextField;
      
      private var useSpirit:MovieClip;
      
      private var callBack:Function;
      
      private var param:Object;
      
      private var levc:LevelConfigVO;
      
      public function UseSpiritToEnterBattle(param1:LevelConfigVO, param2:Function, param3:Object)
      {
         super();
         this.levc = param1;
         this.param = param3;
         this.callBack = param2;
         var _loc7_:Class = ModelManager.getMissionClass("normalBg");
         var _loc6_:Scale9Image = new Scale9Image(new _loc7_());
         this.addChild(_loc6_);
         _loc6_.width = 300;
         _loc6_.height = 150;
         _txt = createTextField(0,22,300,"center",18,6233605);
         _txt.text = "花费" + param1.consume_count + "灵魂开启传送门\n" + "挑战隐藏秘境";
         this.addChild(_txt);
         var _loc5_:Class = ModelManager.getMissionClass("useSpirit");
         useSpirit = new _loc5_();
         this.addChild(useSpirit);
         this.x = 940 / 2 - _loc6_.width / 2;
         this.y = 590 / 2 - _loc6_.height / 2;
         var _loc4_:IMediator = ApplicationFacade.getInstance().retrieveMediator("GameLayer");
         _loc4_.getViewComponent().addChild(this);
         useSpirit.btn_ok.addEventListener("click",onOk);
         useSpirit.btn_cancel.addEventListener("click",onCancle);
         CommandModelManager.pause();
         addmask();
         if(BattleMapBase.Ins)
         {
            BattleMapBase.Ins.onDeactivate(null);
         }
      }
      
      private function onOk(param1:MouseEvent) : void
      {
         this.Destroy();
         var _loc2_:Boolean = true;
         _loc2_ = UserModelManager.getIns().hasEnoughSpirite(Number(levc.consume_count),true);
         callBack.call(null,_loc2_,param);
      }
      
      private function onCancle(param1:MouseEvent) : void
      {
         this.Destroy();
         callBack.call(null,false,param);
      }
      
      private function addmask() : void
      {
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginFill(0,0.5);
         _loc1_.graphics.drawRect(-350,-400,1000,1000);
         _loc1_.graphics.endFill();
         addChildAt(_loc1_,0);
         GameFrame.stage.focus = this;
      }
      
      private function createTextField(param1:int, param2:int, param3:int, param4:String = "center", param5:int = 14, param6:uint = 0, param7:Number = 6) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.selectable = false;
         _loc8_.mouseEnabled = false;
         _loc8_.autoSize = param4;
         _loc8_.x = param1;
         _loc8_.y = param2;
         _loc8_.width = param3;
         var _loc9_:TextFormat = new TextFormat();
         _loc8_.embedFonts = true;
         _loc9_.leading = param7;
         _loc9_.font = TextManager.fonts[TextManager.fontName];
         _loc9_.size = param5;
         _loc9_.align = param4;
         _loc9_.color = param6;
         _loc8_.defaultTextFormat = _loc9_;
         return _loc8_;
      }
      
      public function Destroy() : void
      {
         useSpirit.btn_ok.removeEventListener("click",onOk);
         useSpirit.btn_cancel.removeEventListener("click",onCancle);
         this.parent.removeChild(this);
         CommandModelManager.resume();
      }
   }
}

