package modules.monsterCardLottery.view
{
   import com.greensock.TweenMax;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.EveryDaySetting;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MonsterCardLotteryVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.basic.BasicView;
   import modules.utils.IconLoad;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNumberBar;
   
   public class MCLPropView extends BasicView
   {
      
      private var mcNumberBar:McNumberBar;
      
      private var onePageNum:int = 7;
      
      private var itemIdNums:Array;
      
      private var probabilityShows:Array;
      
      private var dungeonIds:Array;
      
      private var vo:MonsterCardLotteryVo;
      
      private var iconLoad:IconLoad;
      
      private var txtRemain:TextField;
      
      private var txtNum:TextField;
      
      private var propBody:PropBody;
      
      public var id:int;
      
      public function MCLPropView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClipAt("propPanel");
         super.render();
         propMessage = this.createPropBodyMessage(260,450,onePageNum,onePageNum,14);
         propBody = this.createPropBodyMessage(528,297,1,1).propBodys[0];
         iconLoad = new IconLoad();
         iconLoad.x = 455;
         iconLoad.y = 160;
         this.addChild(iconLoad);
         txtRemain = this.createTextField(444,314,220,28,"center",20);
         txtNum = this.createTextField(448,395,220,21,"center",14);
      }
      
      public function setData(param1:Object) : void
      {
         var _loc9_:int = 0;
         var _loc7_:RewardVo = null;
         var _loc2_:int = 0;
         if(mainPanel == null)
         {
            TweenMax.delayedCall(0.2,setData,[param1]);
            return;
         }
         id = Number(param1) + 1;
         this.getMc("title").gotoAndStop(id);
         itemIdNums = [];
         probabilityShows = [];
         dungeonIds = [];
         var _loc3_:Array = [];
         vo = Unify.vo(id,"MonsterCardLottery") as MonsterCardLotteryVo;
         var _loc8_:Array = vo.probabilityShow.split(";");
         var _loc6_:Array = vo.rewardID.split(";");
         var _loc5_:Array = vo.dungeonId.split(";");
         _loc9_ = 0;
         while(_loc9_ < _loc6_.length)
         {
            _loc7_ = Unify.vo(_loc6_[_loc9_],"Reward") as RewardVo;
            _loc3_.push({
               "id":_loc7_.itemIds[0],
               "num":_loc7_.itemNums[0]
            });
            _loc9_++;
         }
         var _loc4_:Array = vo.order.split(";");
         _loc9_ = 0;
         while(_loc9_ < _loc4_.length)
         {
            _loc2_ = int(_loc4_[_loc9_]);
            itemIdNums.push(_loc3_[_loc2_]);
            probabilityShows.push(_loc8_[_loc2_]);
            dungeonIds.push(_loc5_[_loc2_]);
            _loc9_++;
         }
         createMcNumberBar();
         iconLoad.load(iconLoad.getIconUrlByType("monsterCard",vo.icon));
         this.updateText();
      }
      
      public function updateText() : void
      {
         var _loc5_:ConsumeVo = null;
         var _loc7_:String = "freeNum_" + id;
         var _loc3_:Number = Number(EveryDaySetting.getIns().monsterCardLottery[_loc7_] || 0);
         var _loc6_:int = int(vo.vipFreeNum.split(";")[VipModelManager.getIns().vipLevel]);
         var _loc4_:int = _loc6_ - _loc3_;
         var _loc2_:Boolean = _loc4_ > 0;
         propBody.visible = !_loc2_;
         txtRemain.visible = _loc2_;
         if(_loc2_)
         {
            txtRemain.text = "剩余招募次数：" + _loc4_;
         }
         else
         {
            propBody.addPropByItemVo(new ItemVo(int(vo.consume_subType),0));
            propBody.data = null;
            _loc5_ = ConsumeManager.getIns().getShowValues(vo)[0];
            propBody.addFenShu(_loc5_.numFormat,_loc5_.colorItem);
            this.removePBEvent(propBody);
            this.addPBEvent(propBody);
         }
         var _loc1_:int = int(EveryDaySetting.getIns().monsterCardLottery["limit_" + vo.id] || 0);
         _loc1_ = vo.monsterCardLotteryDayNum - _loc1_;
         txtNum.text = Unify.tip(1017,_loc1_);
      }
      
      private function createMcNumberBar() : void
      {
         var _loc1_:TextField = TextManager.createInputTextField(80,1,44,23,"none",16,6233605);
         mcNumberBar = new McNumberBar();
         mcNumberBar.setTotalPageUpdate(itemIdNums.length,onePageNum);
         mcNumberBar.addMcItem(createMcButton("btn_remove",mainPanel),"remove");
         mcNumberBar.addMcItem(createMcButton("btn_add",mainPanel),"add");
         mcNumberBar.addTextItem(_loc1_);
         mcNumberBar.newAddEventListener("change",onChange);
         mcNumberBar.reset();
      }
      
      override protected function removePropBodyAll(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:int = int(param1.propBodys.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = param1.propBodys[_loc4_];
            this.removePBEvent(_loc2_);
            _loc2_.removeIcon();
            _loc4_++;
         }
         param1.removePropAll();
      }
      
      private function onChange(param1:MoonEvent) : void
      {
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc5_:Object = null;
         var _loc11_:PropBody = null;
         var _loc6_:String = null;
         var _loc10_:Number = NaN;
         var _loc2_:Sprite = null;
         var _loc8_:TextField = null;
         var _loc14_:Number = NaN;
         var _loc3_:Bitmap = null;
         var _loc13_:String = null;
         removePropBodyAll(propMessage);
         var _loc12_:int = int(param1.data) - 1;
         Unify.hide(propMessage.array);
         _loc9_ = 0;
         while(_loc9_ < onePageNum)
         {
            _loc7_ = _loc9_ + _loc12_ * onePageNum;
            if(_loc7_ < itemIdNums.length)
            {
               _loc4_ = new ItemVo();
               _loc5_ = itemIdNums[_loc7_];
               _loc4_.setItemIdNum(_loc5_.id,_loc5_.num);
               _loc11_ = propMessage.propBodys[_loc9_];
               _loc11_.addPropByItemVo(_loc4_);
               _loc11_.visible = true;
               _loc6_ = probabilityShows[_loc7_];
               _loc10_ = Number(dungeonIds[_loc7_]);
               _loc2_ = new Sprite();
               _loc8_ = this.createTextField(0,0,60,23,"center",16,16108709);
               _loc8_.text = _loc6_;
               _loc14_ = (_loc11_.width - _loc8_.width) / 2;
               _loc8_.x = _loc14_;
               _loc8_.y = 59;
               _loc2_.addChild(_loc8_);
               _loc11_.data = null;
               if(_loc10_ > 0 && ItemVoManager.getIns().isPassLevel(_loc10_) == false)
               {
                  _loc3_ = this.getBitmap("lock");
                  _loc3_.x = _loc3_.y = 10;
                  _loc2_.addChild(_loc3_);
                  _loc13_ = ItemVoManager.getIns().getLevelConfigName(_loc10_);
                  _loc11_.data = Unify.tip(624,_loc13_);
               }
               _loc11_.addIcon(_loc2_);
            }
            _loc9_++;
         }
         addPropBodyEvent(propMessage);
         if(itemIdNums.length < onePageNum)
         {
            mainPanel["btn_remove"].visible = false;
            mainPanel["btn_add"].visible = false;
         }
      }
      
      override protected function onMousePropHandler(param1:MoonEvent) : void
      {
         var _loc2_:PropBody = param1.currentTarget as PropBody;
         if(_loc2_.prop && param1.type == "mouseOver")
         {
            if(_loc2_.data == null)
            {
               TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,tipType);
            }
            else
            {
               TipsManager.getIns().showSimple(String(_loc2_.data),_loc2_);
            }
         }
      }
      
      public function get hasEmptyBag() : Boolean
      {
         var _loc1_:Boolean = BagModelManager.getIns().commonItems.hasEmptyNum >= vo.bagLimit;
         if(_loc1_ == false)
         {
            alert(0,Unify.tip(407,vo.bagLimit));
         }
         return _loc1_;
      }
      
      override public function dispose() : void
      {
         if(propBody)
         {
            this.removePBEvent(propBody);
            propBody.removeFromParent(true);
            propBody = null;
         }
         super.dispose();
      }
   }
}

