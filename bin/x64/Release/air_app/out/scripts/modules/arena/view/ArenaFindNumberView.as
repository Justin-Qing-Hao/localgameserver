package modules.arena.view
{
   import com.ywxgame.models.manager.EveryWeekSetting;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ChallengeVo;
   import modules.arena.model.ArenaProxy;
   import modules.basic.BasicView;
   
   public class ArenaFindNumberView extends BasicView
   {
      
      protected var t1:TextField;
      
      protected var t2:TextField;
      
      protected var t3:TextField;
      
      protected var t4:TextField;
      
      protected var t5:TextField;
      
      protected var t6:TextField;
      
      protected var txts:Array = [];
      
      protected var vo:ChallengeVo;
      
      public var remainData:Object = {};
      
      public function ArenaFindNumberView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:TextField = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:SimpleButton = null;
         mainPanel = addMovieClip("findPanel");
         super.render();
         t1 = createTextField(135.55,339.85,33,32.1,"center",24,0,false);
         txts.push(t1);
         t2 = createTextField(262.5,358.85,33,32.1,"center",24,0,false);
         txts.push(t2);
         t3 = createTextField(388.5,373.85,33,32.1,"center",24,0,false);
         txts.push(t3);
         t4 = createTextField(515.5,373.85,33,32.1,"center",24,0,false);
         txts.push(t4);
         t5 = createTextField(641.5,359.85,33,32.1,"center",24,0,false);
         txts.push(t5);
         t6 = createTextField(768.5,339.85,33,32.1,"center",24,0,false);
         txts.push(t6);
         vo = ArenaProxy.challengeVo;
         var _loc4_:Array = vo.jjcChallengeNum.split(";");
         _loc8_ = 0;
         while(_loc8_ < txts.length)
         {
            _loc7_ = _loc8_ + 1;
            _loc2_ = int(_loc4_[_loc7_]);
            _loc6_ = txts[_loc8_];
            _loc5_ = getCurrent(_loc7_);
            _loc3_ = _loc2_ - _loc5_;
            _loc6_.text = String(_loc3_);
            remainData[_loc7_] = _loc3_;
            _loc1_ = getBtn("btn" + _loc7_);
            if(_loc3_ == 0 || DateModelManager.getIns().weekChange <= _loc7_)
            {
               buttonIsGray(_loc1_,true);
            }
            _loc8_++;
         }
      }
      
      private function getCurrent(param1:int) : int
      {
         if(this.moduleName == "arena")
         {
            return EveryWeekSetting.getIns().arenaSetting.week[param1] || 0;
         }
         return EveryWeekSetting.getIns().petArenaSetting.week[param1] || 0;
      }
      
      public function update() : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:TextField = null;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:SimpleButton = null;
         var _loc4_:Array = vo.jjcChallengeNum.split(";");
         _loc8_ = 0;
         while(_loc8_ < txts.length)
         {
            _loc7_ = _loc8_ + 1;
            _loc2_ = int(_loc4_[_loc7_]);
            _loc6_ = txts[_loc8_];
            _loc5_ = getCurrent(_loc7_);
            _loc3_ = _loc2_ - _loc5_;
            _loc6_.text = String(_loc3_);
            remainData[_loc7_] = _loc3_;
            _loc1_ = getBtn("btn" + _loc7_);
            if(_loc3_ == 0 || DateModelManager.getIns().weekChange <= _loc7_)
            {
               buttonIsGray(_loc1_,true);
            }
            _loc8_++;
         }
      }
   }
}

