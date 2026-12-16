package modules.petHorse.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import flash.text.TextField;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.vo.players.ItemVo;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   
   public class PHRenameView extends PHAbagView
   {
      
      private var text:TextField;
      
      private var maxChars:int = 6;
      
      public var hasItem:Boolean;
      
      public function PHRenameView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "petHorse";
         onePageNum = 1;
         propMessage = createPropBodyMessage(440,309,onePageNum,onePageNum,7,6);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("renamePanel");
         super.render();
         text = TextManager.createInputTextField(360,240,222,25,"none",18,16777215);
         text.maxChars = maxChars;
         this.addChild(text);
         addProp();
      }
      
      private function addProp() : void
      {
         var _loc1_:ItemVo = new ItemVo();
         _loc1_.setItemIdNum(CommonConfig.petReName);
         propMessage.propBodys[0].addPropByItemVo(_loc1_);
         addPropBodyEvent(propMessage);
      }
      
      override public function updateItem() : void
      {
         text.text = "";
         BagModelManager.getIns().type = "item use";
         var _loc1_:int = BagModelManager.getIns().getUseItemNumById(CommonConfig.petReName);
         var _loc2_:int = 1;
         var _loc3_:String = _loc1_ + "/" + _loc2_;
         var _loc4_:uint = _loc2_ <= _loc1_ ? 62470 : 16711680;
         hasItem = _loc4_ == 62470 ? true : false;
         propMessage.propBodys[0].addFenShu(_loc3_,_loc4_);
      }
      
      override protected function createNumPage(param1:int) : void
      {
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            showTipsManager(_loc2_);
         }
      }
      
      override public function getParam() : Object
      {
         super.getParam();
         param.name = text.text;
         return param;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(GameData.stage)
         {
            GameData.stage.focus = null;
         }
      }
   }
}

