package viewers.container.layers
{
   import com.wdcgame.engine.core.GameFrame;
   import com.wdcgame.engine.display.IDelete;
   import com.wdcgame.frame.ApplicationFacade;
   import com.wdcgame.net.vo.AssetVO;
   import controllers.battle.union.HandUnionBossInfoCmd;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.clearInterval;
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   import models.vo.BattleLevelParam;
   import modules.ModulesBase;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class UnionBossUIBattleLayer extends ModulesBase implements IDelete
   {
      
      private var _timeMc:MovieClip;
      
      private var _toolBottomMc:MovieClip;
      
      private var _lastTime:Number;
      
      private var _mc_rank:MovieClip;
      
      private var _heartEffect:MovieClip;
      
      private var _bagEffect:MovieClip;
      
      private var _guide:MovieClip;
      
      private var _currentTime:Number = 0;
      
      private var _nameTexts:Vector.<TextField>;
      
      private var _damageTexts:Vector.<TextField>;
      
      private var _inter:uint;
      
      private var _totalText:TextField;
      
      private var _bossComingBitmap:Bitmap;
      
      public function UnionBossUIBattleLayer(param1:Vector.<AssetVO>, param2:DisplayObjectContainer = null, param3:Number = 0, param4:Number = 0)
      {
         super(param1,param2,param3,param4);
      }
      
      override protected function drawUI() : void
      {
         var _loc1_:* = null;
         super.drawUI();
         var _loc2_:BattleLevelParam = GameFrame.battleModelManager.levelInfo as BattleLevelParam;
         createUnionRank();
         createTextFields();
         createDamageTextFields();
         _totalText = createTxt(90,4,16777215,16);
         this._mc_rank.addChild(_totalText);
      }
      
      private function createUnionRank() : void
      {
         _mc_rank = getMc("mc_rank");
         addChild(_mc_rank);
         _mc_rank.x = 940 - _mc_rank.width;
         _mc_rank.btn_show.addEventListener("click",onBtnShowClick);
         _mc_rank.btn_hide.addEventListener("click",onBtnHideClick);
         _mc_rank.btn_showRank.addEventListener("click",onBtnShowRankClick);
         _mc_rank.btn_hideRank.addEventListener("click",onBtnHideRankClick);
         _mc_rank.btn_hide.visible = false;
         _mc_rank.btn_hideRank.visible = false;
         onBtnHideRankClick(null);
         onBtnShowRankClick(null);
         _inter = setInterval(update,1000);
         if(HandUnionBossInfoCmd.getCountDownOpenTime() > 0)
         {
            this._bossComingBitmap = getBitmap("bossComing");
            this.addChild(this._bossComingBitmap);
            this._bossComingBitmap.x = 940 / 2 - this._bossComingBitmap.width / 2;
            this._bossComingBitmap.y = 220;
         }
      }
      
      private function onBtnShowClick(param1:MouseEvent) : void
      {
         _mc_rank.btn_show.visible = false;
         _mc_rank.btn_hide.visible = true;
         ApplicationFacade.getInstance().sendNotification("NF_UNION_BOSS_SHOW_OTHER_PLAYERS",true);
      }
      
      private function onBtnHideClick(param1:MouseEvent) : void
      {
         _mc_rank.btn_show.visible = true;
         _mc_rank.btn_hide.visible = false;
         ApplicationFacade.getInstance().sendNotification("NF_UNION_BOSS_SHOW_OTHER_PLAYERS",false);
      }
      
      private function onBtnShowRankClick(param1:MouseEvent) : void
      {
         _mc_rank.btn_showRank.visible = false;
         _mc_rank.btn_hideRank.visible = true;
         _mc_rank.mc.visible = true;
      }
      
      private function onBtnHideRankClick(param1:MouseEvent) : void
      {
         _mc_rank.btn_showRank.visible = true;
         _mc_rank.btn_hideRank.visible = false;
         _mc_rank.mc.visible = false;
      }
      
      private function getBitmap(param1:String) : Bitmap
      {
         var _loc2_:* = null;
         var _loc3_:Class = _ass.getClass(param1) as Class;
         return new Bitmap(new _loc3_());
      }
      
      private function getMc(param1:String) : MovieClip
      {
         var _loc2_:* = null;
         var _loc3_:Class = _ass.getClass(param1) as Class;
         return new _loc3_();
      }
      
      public function update(param1:Array = null) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         if(this._bossComingBitmap)
         {
            if(HandUnionBossInfoCmd.getCountDownOpenTime() <= 0)
            {
               this._bossComingBitmap.bitmapData.dispose();
               this.removeChild(this._bossComingBitmap);
               this._bossComingBitmap = null;
            }
         }
         if(isNaN(this._lastTime))
         {
            this._lastTime = 0;
         }
         var _loc2_:Number = getTimer();
         if(_loc2_ - this._lastTime < 2000)
         {
            return;
         }
         this._lastTime = _loc2_;
         if(param1 == null)
         {
            param1 = HandUnionBossInfoCmd.getTop20DamageRank();
         }
         if(!_nameTexts)
         {
            createTextFields();
            createDamageTextFields();
         }
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(_loc3_ == 0)
            {
               _nameTexts[_loc3_].text = param1[_loc3_].text;
            }
            else
            {
               _nameTexts[_loc3_].text = param1[_loc3_].name;
            }
            _loc3_++;
         }
         _loc3_ = 1;
         while(_loc3_ < param1.length)
         {
            _damageTexts[_loc3_].text = param1[_loc3_].text;
            _loc3_++;
         }
         if(_totalText)
         {
            _totalText.text = HandUnionBossInfoCmd.getTotalText();
         }
      }
      
      private function createDamageTextFields() : void
      {
         var _loc1_:TextField = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         _damageTexts = new Vector.<TextField>(11);
         var _loc2_:* = 13421772;
         _loc4_ = 118;
         _loc3_ = 55;
         _loc5_ = 1;
         while(_loc5_ <= 10)
         {
            if(_loc5_ == 1)
            {
               _loc2_ = 16737792;
            }
            else if(_loc5_ == 2)
            {
               _loc2_ = 14855175;
            }
            else if(_loc5_ == 3)
            {
               _loc2_ = 11678701;
            }
            else
            {
               _loc2_ = 13421772;
            }
            _loc1_ = createTxt(_loc4_,_loc3_,_loc2_);
            _mc_rank.mc.addChild(_loc1_);
            _loc3_ += 20;
            _damageTexts[_loc5_] = _loc1_;
            _loc5_++;
         }
      }
      
      private function createTextFields() : void
      {
         var _loc1_:TextField = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         _nameTexts = new Vector.<TextField>(11);
         var _loc2_:* = 13421772;
         _loc5_ = 0;
         while(_loc5_ < 11)
         {
            if(_loc5_ == 0)
            {
               _loc2_ = 14716212;
               _loc4_ = 6;
               _loc3_ = 31;
            }
            else if(_loc5_ == 1)
            {
               _loc2_ = 16737792;
               _loc3_ = 55;
            }
            else if(_loc5_ == 2)
            {
               _loc2_ = 14855175;
            }
            else if(_loc5_ == 3)
            {
               _loc2_ = 11678701;
            }
            else
            {
               _loc2_ = 13421772;
            }
            _loc1_ = createTxt(_loc4_,_loc3_,_loc2_);
            if(_loc5_ == 0)
            {
               _loc1_.autoSize = "left";
            }
            _loc1_.width = 85;
            _mc_rank.mc.addChild(_loc1_);
            _loc4_ = 26;
            _loc3_ += 20;
            if(_loc5_ == 0)
            {
               _loc1_.mouseEnabled = true;
               _loc1_.addEventListener("mouseOver",onMo);
            }
            _nameTexts[_loc5_] = _loc1_;
            _loc5_++;
         }
      }
      
      protected function onMo(param1:MouseEvent) : void
      {
         TipsManager.getIns().showSimple(HandUnionBossInfoCmd.getTotalDamage(),param1.target as DisplayObject);
      }
      
      private function createTxt(param1:int, param2:int, param3:uint, param4:int = 14) : TextField
      {
         var _loc5_:TextField = new TextField();
         _loc5_.selectable = false;
         _loc5_.mouseEnabled = false;
         _loc5_.x = param1;
         _loc5_.y = param2;
         var _loc6_:TextFormat = new TextFormat();
         _loc5_.embedFonts = true;
         _loc6_.leading = 0;
         _loc6_.font = TextManager.fonts[TextManager.fontName];
         _loc6_.size = param4;
         _loc6_.color = param3;
         _loc5_.defaultTextFormat = _loc6_;
         return _loc5_;
      }
      
      override public function Destroy() : void
      {
         clearInterval(_inter);
         super.Destroy();
      }
   }
}

