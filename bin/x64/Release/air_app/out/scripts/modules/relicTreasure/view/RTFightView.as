package modules.relicTreasure.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.RelicEventVo;
   import models.vo.module.RelicTreasureVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.relicTreasure.model.RelicTreasureProxy;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.TextManager;
   
   public class RTFightView extends BasicView
   {
      
      public var vo:RelicTreasureVo;
      
      public var eVo:RelicEventVo;
      
      private var txtTitle:TextField;
      
      private var txtRemain:TextField;
      
      private var txtNum:TextField;
      
      private var lockIcon:MovieClip;
      
      private var npc:MovieClip;
      
      public function RTFightView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("fightPanel");
         super.render();
         propMessage = this.createPropBodyMessage(520,327,3,3,10);
         txtTitle = TextManager.createTextMultiline(325,176,390,110,18,13433557,true,2848058);
         this.addChild(txtTitle);
         txtRemain = this.createTextField(455,437,125,25,"center",16,4556335);
         txtNum = this.createTextField(597,481,129,25,"right",18,2848058);
         lockIcon = this.getMc("lockIcon");
         help = new BasicHelp(mainPanel);
         help.displayEvent("lockIcon",371);
         npc = this.getMc("npc");
      }
      
      public function setData(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:PropBody = null;
         vo = param1 as RelicTreasureVo;
         var _loc4_:int = Number(vo.eventId);
         eVo = Unify.vo(_loc4_,"RelicEvent");
         this.removePropBodyAll(propMessage);
         txtTitle.text = eVo.describe;
         var _loc5_:Array = eVo.showPropId.split(";");
         propMessage.setCenterRank(_loc5_.length);
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc3_ = String(_loc5_[_loc7_]).split(",");
            _loc2_ = propMessage.propBodys[_loc7_];
            _loc2_.addPropByItemVo(new ItemVo(_loc3_[0],_loc3_[1]));
            _loc7_++;
         }
         this.addPropBodyEvent(propMessage);
         txtRemain.text = "剩余奖励次数：" + RelicTreasureProxy.rewardCnt(vo);
         txtNum.text = Unify.getItemNameNum(RelicTreasureProxy.itemId);
         var _loc6_:Boolean = vo.eventId == "4";
         lockIcon.visible = _loc6_;
         npc.gotoAndStop(_loc6_ ? 2 : 1);
      }
      
      public function updateEvent(param1:Object) : void
      {
         trace(param1);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

