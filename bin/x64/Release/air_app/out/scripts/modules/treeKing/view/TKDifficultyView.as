package modules.treeKing.view
{
   import com.wdcgame.engine.managers.LevelModelManager;
   import com.wdcgame.engine.model.LevelConfigVO;
   import com.wdcgame.engine.model.LevelRecordVO;
   import com.wdcgame.net.AssetManager;
   import com.ywxgame.models.manager.FightPowerManager;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   
   public class TKDifficultyView extends BasicView
   {
      
      private var txtNum:TextField;
      
      private var txtTip:TextField;
      
      private var numRemain:int;
      
      private var levelVo:LevelConfigVO;
      
      private var totalProp:int = 3;
      
      public var difficultyId:int = 700601;
      
      public var count:int = 1;
      
      public function TKDifficultyView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         mainPanel = addMovieClipAt("difficultyPanel");
         super.render();
         txtNum = createTextField(286,427,370,25,"center",18,16776960,true);
         txtTip = createTextField(379,563,188,23,"center",16,16777215,true);
         this.propMessage = createPropBodyMessage(391,459,totalProp,totalProp,5);
         levelVo = ItemVoManager.getIns().getLevelConfigVo(difficultyId);
         var _loc1_:Array = levelVo.icon.split(";");
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            this.loadIcon(_loc1_[_loc2_],this.getMc("icon" + _loc2_));
            _loc2_++;
         }
         this.showProp();
         this.update();
         this.updateBtn();
         help = new BasicHelp(mainPanel);
         help.tip.addDisplayEvent("btnAdd",929);
      }
      
      protected function loadIcon(param1:String, param2:MovieClip) : void
      {
         var _loc5_:MovieClip = param2.container;
         var _loc3_:IconLoad = new IconLoad();
         var _loc4_:String = _loc3_.getIconUrlByType("treeKing",param1);
         _loc3_.load(_loc4_);
         AssetManager.getIns().addBattleByUrl(_loc4_);
         _loc5_.addChild(_loc3_);
      }
      
      protected function showProp() : void
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:PropBody = null;
         var _loc2_:Vector.<Number> = levelVo.showItemIds;
         Unify.hide(this.propMessage.array);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc1_ = _loc2_[_loc4_];
            if(_loc4_ < this.propMessage.array.length)
            {
               _loc3_ = this.propMessage.array[_loc4_];
               _loc3_.addPropByItemVo(new ItemVo(_loc1_,0));
               _loc3_.visible = true;
            }
            _loc4_++;
         }
         this.addPropBodyEvent(propMessage);
      }
      
      public function setData(param1:Object) : void
      {
         if(param1.hasOwnProperty("dungeonId"))
         {
            difficultyId = param1.dungeonId;
         }
         count = param1.cnt;
         this.update();
      }
      
      public function update() : void
      {
         if(txtNum)
         {
            txtNum.text = "本周剩余挑战次数：" + count;
            this.getBtn("btnAdd").visible = count == 0;
         }
      }
      
      private function updateBtn() : void
      {
         var _loc1_:Number = FightPowerManager.getIns().currentFightPrower;
         var _loc4_:Number = levelVo.powerMin2;
         var _loc5_:int = Number(levelVo.prevId);
         var _loc2_:LevelRecordVO = LevelModelManager.getIns().getRecordById(_loc5_);
         var _loc3_:SimpleButton = this.getBtn("btnFight");
         if(_loc2_ && _loc2_.passNum > 0 && _loc1_ >= _loc4_)
         {
            txtTip.text = "";
            this.buttonIsGray(_loc3_,false);
         }
         else
         {
            txtTip.text = Unify.tip(927);
            this.buttonIsGray(_loc3_,true);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

