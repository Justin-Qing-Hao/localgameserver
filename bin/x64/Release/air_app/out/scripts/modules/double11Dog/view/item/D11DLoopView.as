package modules.double11Dog.view.item
{
   import com.peachpit.aas3wdp.iterators.ArrayIterator;
   import com.peachpit.aas3wdp.iterators.IIterator;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import models.vo.module.Double11DogVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import modules.utils.prop.Prop;
   import modules.utils.time.ITime;
   import modules.utils.time.TimeFactory;
   
   public class D11DLoopView extends BasicView
   {
      
      protected var items:Array = [];
      
      protected var maskIcon:MovieClip;
      
      protected var container:Sprite;
      
      protected var time:ITime;
      
      protected var playTime:int = 2000;
      
      protected var interval:int = 100;
      
      protected var curr:int = 0;
      
      protected var total:int = 0;
      
      protected var iterator:IIterator;
      
      public var data:Object;
      
      public function D11DLoopView(param1:String)
      {
         this.moduleName = param1;
         super();
         this.x = 167;
         this.y = 509;
         this.maskIcon = this.addMovieClipAt("maskIcon");
         this.container = new Sprite();
         this.addChildAt(this.container,0);
         this.createItem();
      }
      
      protected function createItem() : void
      {
         var _loc5_:int = 0;
         var _loc4_:Double11DogVo = null;
         var _loc1_:Prop = null;
         var _loc2_:int = 11;
         var _loc3_:Array = ItemVoManager.getIns().getConfigVosByKey("Double11Dog");
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = _loc3_[_loc5_];
            _loc1_ = new Prop(_loc4_.propId);
            items.push(_loc1_);
            _loc5_++;
         }
         items = Unify.getRandomArrayByArray(items);
         iterator = new ArrayIterator(items);
      }
      
      public function start() : void
      {
         this.maskIcon.visible = false;
         this.curr = 0;
         this.total = this.playTime / this.interval;
         time = TimeFactory.getIns().createTime(this.name,"up",interval);
         time.setBackFunction(onLoop);
         time.setTimeStart(0);
      }
      
      public function onLoop(param1:Object) : void
      {
         var _loc2_:Prop = null;
         this.curr++;
         if(this.curr == this.total)
         {
            this.over();
         }
         else
         {
            this.container.removeChildren();
            if(!iterator.hasNext())
            {
               iterator.reset();
            }
            _loc2_ = iterator.next() as Prop;
            this.container.addChild(_loc2_);
         }
      }
      
      public function over() : void
      {
         var _loc2_:Prop = null;
         setTimeout(show,1000);
         TimeFactory.getIns().removeTime(this.name);
         var _loc1_:Object = data.give[0];
         this.container.removeChildren();
         iterator.reset();
         while(iterator.hasNext())
         {
            _loc2_ = iterator.next() as Prop;
            if(_loc2_.propVo.describe == _loc1_.subType)
            {
               this.container.addChild(_loc2_);
               return;
            }
         }
      }
      
      protected function show() : void
      {
         this.container.removeChildren();
         this.maskIcon.visible = true;
         this.newDispatchEvent("over");
      }
   }
}

