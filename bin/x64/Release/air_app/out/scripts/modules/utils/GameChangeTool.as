package modules.utils
{
   import com.bit101.components.Accordion;
   import com.bit101.components.InputText;
   import com.bit101.components.Label;
   import com.bit101.components.List;
   import com.bit101.components.PushButton;
   import com.bit101.components.Window;
   import com.wdcgame.utils.VoBasic;
   import flash.display.Sprite;
   import flash.events.Event;
   import modules.basic.BasicView;
   
   public class GameChangeTool extends BasicView
   {
      
      private var accrdion:Accordion;
      
      private var window:Window;
      
      private var content:Sprite;
      
      private var vo:VoBasic;
      
      private var vos:Array;
      
      private var list:List;
      
      private var txts:Object = {};
      
      public function GameChangeTool(param1:Array)
      {
         this.vos = param1;
         this.vo = param1[0];
         super();
      }
      
      override protected function render() : void
      {
         new PushButton(this,0,0,"修改数据",handler);
      }
      
      public function handler(param1:Event) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         accrdion = new Accordion(this,0,0);
         accrdion.setSize(250,330);
         window = accrdion.getWindowAt(0);
         window.title = "*游戏参数修改*";
         window.hasMinimizeButton = true;
         window.hasCloseButton = true;
         window.addEventListener("close",onClose);
         content = new Sprite();
         window.addChild(content);
         this.updateData();
         window = accrdion.getWindowAt(1);
         window.title = "*游戏数据选择*";
         window.hasMinimizeButton = true;
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < vos.length)
         {
            _loc3_ = vos[_loc4_];
            name = _loc3_.id;
            if(_loc3_.hasOwnProperty("name"))
            {
               name += "-" + _loc3_.name;
            }
            _loc2_.push(name);
            _loc4_++;
         }
         list = new List(window,0,0,_loc2_);
         list.setSize(240,300);
         list.addEventListener("select",onSelect);
      }
      
      private function updateData() : void
      {
         var _loc2_:String = null;
         var _loc4_:int = 0;
         window = accrdion.getWindowAt(0);
         content.removeChildren();
         var _loc3_:Object = vo.cloneToObject();
         var _loc5_:int = 0;
         for(var _loc1_:String in _loc3_)
         {
            _loc2_ = _loc3_[_loc1_];
            _loc4_ = 20 * _loc5_++;
            new Label(content,0,_loc4_,_loc1_);
            txts[_loc1_] = new InputText(content,120,_loc4_,_loc2_);
         }
         new PushButton(content,0,_loc4_ + 20,"提交",onSubmit);
         window.setSize(250,_loc4_ + 70);
      }
      
      private function onSelect(param1:Event) : void
      {
         var _loc2_:int = list.selectedIndex;
         this.vo = vos[_loc2_];
         this.updateData();
      }
      
      private function onClose(param1:Event) : void
      {
         this.removeFromParent();
      }
      
      private function onSubmit(param1:Event) : void
      {
         var _loc4_:InputText = null;
         var _loc3_:Object = vo.cloneToObject();
         for(var _loc2_:String in _loc3_)
         {
            _loc4_ = txts[_loc2_];
            _loc3_[_loc2_] = _loc4_.text;
         }
         vo.buildFromObject(_loc3_);
         CreateComponent.createAutoWarnBar("修改成功，请关闭重新开始");
      }
   }
}

