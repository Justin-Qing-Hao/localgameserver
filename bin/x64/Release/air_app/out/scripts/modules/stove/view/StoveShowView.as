package modules.stove.view
{
   import com.ywxgame.face.IData;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class StoveShowView extends BasicView implements IData
   {
      
      private var txt:TextField;
      
      private var _isSuccess:Boolean;
      
      public function StoveShowView()
      {
         super();
      }
      
      public function get isSuccess() : Boolean
      {
         return _isSuccess;
      }
      
      override protected function initialization() : void
      {
         txt = TextManager.createTextMultiline(348,271,220,60,18,16777164);
         propMessage = createPropBodyMessage(432,342,2,2,20);
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("succeedPanel");
         mainPanel.addChild(txt);
         mainPanel.addChild(propMessage);
         super.render();
      }
      
      public function setData(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:String = null;
         var _loc5_:String = null;
         var _loc3_:String = null;
         Unify.hide(propMessage.array);
         txt.htmlText = "";
         if(param1.give.length > 0)
         {
            this.visible = true;
            _loc7_ = 0;
            while(_loc7_ < param1.give.length)
            {
               _loc2_ = int(param1.give[_loc7_].subType);
               _loc4_ = int(param1.give[_loc7_].count);
               _loc6_ = ItemVoManager.getIns().getTipsContentById(178);
               _loc5_ = TipsManager.selectColor(_loc6_,"#FFFFCC");
               _loc3_ = TipsManager.selectColor(ItemVoManager.getIns().getPropName(_loc2_),"#FFFF00");
               txt.htmlText += _loc5_ + _loc3_ + "\n";
               propMessage.propBodys[_loc7_].visible = true;
               propMessage.propBodys[_loc7_].addProp(new Prop(_loc2_));
               propMessage.propBodys[_loc7_].addFenShu(_loc4_.toString());
               _isSuccess = true;
               _loc7_++;
            }
         }
         else
         {
            this.visible = false;
            CreateComponent.createAutoWarnBar("练制失败",3,177);
            _isSuccess = false;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

