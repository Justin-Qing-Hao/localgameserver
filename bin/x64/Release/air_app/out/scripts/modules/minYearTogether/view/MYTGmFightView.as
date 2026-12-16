package modules.minYearTogether.view
{
   import com.ywxgame.models.manager.ShareCountManager;
   import flash.text.TextField;
   import models.vo.module.ActivityVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.minYearTogether.model.MYTProxy;
   import modules.utils.LayoutManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class MYTGmFightView extends BasicView
   {
      
      protected var btnFight1:McMoreButton;
      
      protected var btnFight2:McMoreButton;
      
      protected var name:String;
      
      protected var activeId:int;
      
      protected var dungeonHelperId:int;
      
      protected var txtFight:TextField;
      
      protected var txtNum:TextField;
      
      protected var vo:ActivityVo;
      
      protected var data:Object = {};
      
      public function MYTGmFightView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("gmFightPanel");
         super.render();
         dungeonHelperId = 7;
         activeId = MYTProxy.help.childIds[2];
         this.initView();
         this.setConfigVo(activeId);
         this.createProp();
      }
      
      protected function createProp() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemVo = null;
         propMessage = this.createPropBodyMessage(0,0,3);
         LayoutManager.displayRankPart(propMessage.array,[1,1,30,0,365,326],[2,2,30,0,629,326]);
         _loc2_ = 0;
         while(_loc2_ < vo.itemIds.length)
         {
            _loc1_ = new ItemVo(vo.itemIds[_loc2_],0);
            propMessage.propBodys[_loc2_].addPropByItemVo(_loc1_);
            _loc2_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      protected function initView() : void
      {
         initText();
         btnFight1 = createMcMoreButton("btnFight_0");
         btnFight2 = createMcMoreButton("btnFight_1");
      }
      
      protected function initText() : void
      {
         txtNum = createTextField(446,457,188,25,"center",18,16776960,true);
         this.createtTitleTextMultiline(325,247,477,50,"",1207,16,16774879,true,8989725);
         this.createTitleText(274,427,240,"",1208,"center",16);
         this.createTitleText(586,427,240,"",1209,"center",16);
      }
      
      protected function setConfigVo(param1:int) : void
      {
         vo = Unify.vo(param1,"Activity");
         var _loc2_:int = getDungeonId(0);
         var _loc3_:int = ShareCountManager.box3;
         txtNum.text = "今日剩余挑战次数：" + _loc3_;
         data = {
            "remain":_loc3_,
            "id":_loc2_
         };
         if(_loc3_ == 0)
         {
            btnFight1.currentPage = 1;
            btnFight2.currentPage = 1;
            txtNum.text = "花费" + ItemVoManager.getIns().getLevelConfigVo(_loc2_).consume_count + "点券可以再次挑战";
         }
      }
      
      protected function getDungeonId(param1:int) : int
      {
         return int(vo.dungeonId.split(";")[param1]);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McMoreButton = param1.currentTarget as McMoreButton;
         data.id = getDungeonId(int(_loc2_.buttonmc.name.split("_")[1]));
         this.newDispatchEvent("event-click",data);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

