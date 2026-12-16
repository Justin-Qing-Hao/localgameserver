package modules.utils
{
   import com.ywxgame.models.manager.ConsumeManager;
   import com.ywxgame.models.manager.FairyManager;
   import com.ywxgame.models.manager.HaloManager;
   import com.ywxgame.models.manager.TaskManager;
   import com.ywxgame.models.manager.WingManager;
   import com.ywxgame.models.vo.ConsumeVo;
   import flash.display.MovieClip;
   import flash.utils.setTimeout;
   import models.vo.fairy.FairyEvolveVo;
   import models.vo.fairy.FairyVo;
   import models.vo.module.HaloVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingVo;
   import modules.basic.BasicView;
   import modules.utils.prop.PropBody;
   import modules.utils.prop.PropMessage;
   import org.moon.event.MoonEvent;
   
   public class MarkLabel extends BasicView
   {
      
      protected var labels:Array = [];
      
      public function MarkLabel(param1:String)
      {
         super();
         this.moduleName = param1;
      }
      
      public function setPropMessage(param1:PropMessage) : void
      {
         var _loc4_:int = 0;
         var _loc2_:PropBody = null;
         var _loc3_:MovieClip = null;
         this.propMessage = param1;
         _loc4_ = 0;
         while(_loc4_ < param1.propBodys.length)
         {
            _loc2_ = param1.propBodys[_loc4_];
            _loc3_ = this.addMovieClip("markLabel");
            _loc3_.stop();
            labels.push(_loc3_);
            _loc3_.x = param1.x + _loc2_.x - _loc3_.width;
            _loc3_.y = param1.y + _loc2_.y;
            _loc4_++;
         }
         _loc2_.newAddEventListener("remove",delayUpdate);
         this.update();
      }
      
      protected function delayUpdate(param1:MoonEvent) : void
      {
         setTimeout(update,100);
      }
      
      public function update() : void
      {
         var _loc4_:ConsumeVo = null;
         var _loc11_:int = 0;
         var _loc17_:PropBody = null;
         var _loc9_:MovieClip = null;
         var _loc8_:ItemVo = null;
         var _loc18_:int = 0;
         var _loc1_:WingVo = null;
         var _loc10_:ItemVo = null;
         var _loc22_:Boolean = false;
         var _loc7_:int = 0;
         var _loc21_:int = 0;
         var _loc23_:ItemVo = null;
         var _loc12_:FairyVo = null;
         var _loc16_:FairyEvolveVo = null;
         var _loc14_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc15_:Boolean = false;
         var _loc2_:String = null;
         var _loc19_:FairyEvolveVo = null;
         var _loc20_:FairyVo = null;
         var _loc6_:Vector.<ConsumeVo> = undefined;
         var _loc5_:HaloVo = null;
         var _loc13_:Boolean = false;
         if(propMessage && propMessage.propBodys)
         {
            _loc11_ = 0;
            while(_loc11_ < propMessage.propBodys.length)
            {
               _loc17_ = propMessage.propBodys[_loc11_];
               _loc9_ = this.labels[_loc11_];
               _loc9_.visible = _loc17_.hasProp;
               if(_loc9_.visible)
               {
                  _loc8_ = _loc17_.prop.itemVo;
                  _loc18_ = _loc8_.level;
                  if(_loc17_.prop.itemType == "wing")
                  {
                     _loc1_ = WingManager.getIns().getWingVo(_loc8_.id,_loc18_);
                     _loc10_ = WingManager.getIns().getWingItemVo(_loc1_.originalWingId);
                     if(_loc10_)
                     {
                        _loc1_ = WingManager.getIns().getWingVo(_loc8_.id,_loc18_ + 1);
                     }
                     _loc9_.gotoAndStop(_loc10_ == null ? 1 : 2);
                     if(_loc1_)
                     {
                        _loc22_ = TaskManager.getIns().taskIsCompleteById(_loc1_.taskId);
                        _loc9_.visible = _loc22_;
                        if(_loc22_)
                        {
                           _loc7_ = int(_loc1_.consume_count);
                           _loc21_ = int(_loc1_.consume_subType);
                           _loc4_ = ConsumeManager.getIns().getConsumeVoById(_loc21_,_loc7_);
                           _loc9_.visible = _loc4_.hasItem;
                        }
                     }
                     else
                     {
                        _loc9_.visible = false;
                     }
                     if(_loc9_.visible === false)
                     {
                        _loc9_.gotoAndStop(1);
                        if(_loc10_)
                        {
                           _loc9_.visible = WingManager.getIns().checkWingFacade(_loc10_);
                        }
                     }
                  }
                  else if(_loc17_.prop.itemType == "fairy")
                  {
                     _loc23_ = FairyManager.getIns().getItemVo(_loc8_.id);
                     _loc9_.gotoAndStop(_loc23_ == null ? 1 : 2);
                     if(_loc9_.currentFrame == 1)
                     {
                        _loc12_ = _loc17_.prop.fairyVo;
                        _loc16_ = ItemVoManager.getIns().getConfigVoById(_loc12_.originalId + "_" + 0,"FairyEvolve") as FairyEvolveVo;
                        _loc14_ = Number(_loc16_.consume_subType);
                        _loc3_ = Number(_loc16_.consume_count);
                        _loc4_ = ConsumeManager.getIns().getConsumeVoById(_loc14_,_loc3_);
                        _loc9_.visible = _loc4_.hasItem;
                     }
                     else
                     {
                        _loc15_ = true;
                        _loc2_ = _loc23_.id + "_" + _loc23_.step;
                        _loc9_.visible = ItemVoManager.getIns().hasConfigVoById(_loc2_,"FairyEvolve");
                        if(_loc9_.visible)
                        {
                           _loc19_ = ItemVoManager.getIns().getConfigVoById(_loc2_,"FairyEvolve") as FairyEvolveVo;
                           _loc9_.visible = _loc8_.level >= _loc19_.evolveLevel;
                           if(_loc9_.visible)
                           {
                              _loc20_ = FairyManager.getIns().getFairyVo(_loc8_.id,_loc8_.step + 1);
                              _loc6_ = ConsumeManager.getIns().getShowValues(_loc19_);
                              for each(_loc4_ in _loc6_)
                              {
                                 if(!_loc4_.hasItem)
                                 {
                                    _loc15_ = false;
                                 }
                              }
                              _loc9_.visible = _loc15_;
                           }
                        }
                     }
                  }
                  else if(_loc17_.prop.classType == 23)
                  {
                     _loc5_ = Unify.vo(_loc8_.id,"Halo");
                     _loc13_ = Boolean(HaloManager.getIns().getActiveHalo(_loc8_.id));
                     _loc9_.gotoAndStop(1);
                     if(!_loc13_)
                     {
                        _loc4_ = ConsumeManager.getIns().getShowValues(_loc5_)[0];
                        _loc9_.visible = _loc4_.hasItem;
                     }
                     else
                     {
                        _loc9_.visible = HaloManager.getIns().checkHaloFacade(_loc5_);
                     }
                  }
               }
               _loc11_++;
            }
         }
      }
      
      override public function dispose() : void
      {
      }
   }
}

