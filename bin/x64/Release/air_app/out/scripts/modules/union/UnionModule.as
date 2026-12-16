package modules.union
{
   import com.ywxgame.models.manager.UnionManager;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.NpcVo;
   import models.vo.module.ItemVoManager;
   import modules.BasicModule;
   import org.moon.TextManager;
   
   public class UnionModule extends BasicModule
   {
      
      private var btns:Array;
      
      private var txtTitle:TextField;
      
      private var txtDec:TextField;
      
      public function UnionModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("mainPanel");
         this.addChildAt(mainPanel,0);
         super.render();
         btns = [mainPanel["btn_addUnion"],mainPanel["btn_create"],mainPanel["btn_myUnion"],mainPanel["btn_list"]];
         if(UnionManager.getIns().myUnionId == "")
         {
            setButton([{
               "x":402,
               "v":true
            },{
               "x":527,
               "v":true
            },{
               "x":402,
               "v":false
            },{
               "x":527,
               "v":false
            }]);
         }
         else
         {
            setButton([{
               "x":402,
               "v":false
            },{
               "x":527,
               "v":false
            },{
               "x":402,
               "v":true
            },{
               "x":527,
               "v":true
            }]);
         }
         txtTitle = createTextField(398,193,210,25,"left",18,0);
         txtDec = TextManager.createTextMultiline(392,222,416,95,18);
         mainPanel.addChild(txtTitle);
         mainPanel.addChild(txtDec);
         var _loc1_:NpcVo = ItemVoManager.getIns().getConfigVoById(2506,"Npc") as NpcVo;
         txtTitle.text = _loc1_.name;
         txtDec.text = _loc1_.describe;
      }
      
      private function setButton(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:SimpleButton = null;
         var _loc3_:Object = null;
         _loc4_ = 0;
         while(_loc4_ < btns.length)
         {
            _loc2_ = btns[_loc4_];
            _loc3_ = param1[_loc4_];
            _loc2_.x = _loc3_.x;
            _loc2_.y = 326;
            _loc2_.visible = _loc3_.v;
            _loc4_++;
         }
      }
      
      public function hideNpcTalk() : void
      {
         mainPanel.visible = false;
      }
      
      public function showNpcTalk() : void
      {
         mainPanel.visible = true;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

