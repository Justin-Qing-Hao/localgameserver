package modules.teamThree.view
{
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.ShareCountManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.DungeonTreasureShareVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class TTRewardView extends BasicView
   {
      
      private var txtNum1:TextField;
      
      private var txtNum2:TextField;
      
      private var mcNumberBar:McNumberBar;
      
      private var isShowTip:Boolean;
      
      public var addCnt:int = 0;
      
      private var vo:DungeonTreasureShareVo;
      
      private var totalRemain:int;
      
      public function TTRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("moveReward");
         super.render();
         vo = Unify.vo(1400100,"DungeonTreasureShare");
         txtNum1 = this.createTextField(542,161,15,25,"left",18,16724736);
         txtNum2 = this.createTextField(470,204,26,25,"left",18,16724736);
         this.createtTitleTextMultiline(258,415,420,50,"",1004,16,10768174);
         this.propMessage = this.createPropBodyMessage(448,275);
         this.createMcNumberBar();
         this.updateProp();
      }
      
      public function updateProp() : void
      {
         if(!this.propMessage)
         {
            return;
         }
         var _loc3_:PropBody = this.propMessage.propBodys[0];
         var _loc2_:int = vo.consumePropId;
         if(!_loc3_.prop)
         {
            _loc3_.addPropByItemVo(new ItemVo(_loc2_));
            this.addPropBodyEvent(propMessage);
         }
         var _loc4_:ConsumeVo = ConsumeManager.getIns().getConsumeVoById(_loc2_,0);
         _loc3_.addFenShu(_loc4_.numFormat,_loc4_.colorItem);
         totalRemain = ShareCountManager.box1;
         this.txtNum1.text = String(totalRemain);
         addCnt = 0;
         var _loc1_:int = Number(_loc4_.numFormat.split("/")[0]);
         _loc1_ = _loc1_ < vo.consumePropNumMax ? _loc1_ : vo.consumePropNumMax;
         _loc1_ = _loc1_ < totalRemain - 1 ? _loc1_ : totalRemain - 1;
         mcNumberBar.totalPage = _loc1_;
         mcNumberBar.reset();
         this.updateTxtNum2();
      }
      
      private function createMcNumberBar() : void
      {
         mcNumberBar = new McNumberBar();
         var _loc2_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         var _loc1_:MovieClip = mainPanel["numMc"];
         _loc1_.addChild(_loc2_);
         _loc2_.text = "0";
         mcNumberBar.minValue = 0;
         mcNumberBar.addMcItem(createMcButton("btn_remove",_loc1_),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",_loc1_),"add");
         mcNumberBar.addTextItem(_loc2_);
         mcNumberBar.newAddEventListener("change",this.onUpdateText);
      }
      
      private function onUpdateText(param1:MoonEvent) : void
      {
         var _loc2_:Array = null;
         addCnt = int(param1.data);
         addCnt = Math.max(0,addCnt);
         this.updateTxtNum2();
         if(isShowTip)
         {
            _loc2_ = Unify.tip(1005).split(";");
            if(!BagModelManager.getIns().getUseItemVoById(vo.consumePropId))
            {
               this.alert(0,_loc2_[0]);
            }
            else if(totalRemain == 0)
            {
               this.alert(0,_loc2_[1]);
            }
         }
         isShowTip = true;
      }
      
      private function updateTxtNum2() : void
      {
         this.txtNum2.text = "+" + addCnt;
         var _loc1_:int = vo.consumePropId;
         var _loc2_:PropBody = this.propMessage.propBodys[0];
         var _loc3_:ConsumeVo = ConsumeManager.getIns().getConsumeVoById(_loc1_,addCnt);
         _loc2_.addFenShu(_loc3_.numFormat,_loc3_.colorItem);
      }
   }
}

