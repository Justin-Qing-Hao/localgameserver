package modules.changeStrong.view
{
   import com.peachpit.aas3wdp.iterators.IIterator;
   import com.ywxgame.models.manager.BagModelManager;
   import com.ywxgame.models.manager.CSManager;
   import com.ywxgame.models.manager.WingManager;
   import models.vo.module.StrongerShowVo;
   import models.vo.players.ItemVo;
   import models.vo.wing.WingVo;
   import modules.changeStrong.utils.LeftItem;
   import modules.utils.Unify;
   import modules.utils.prop.PropBody;
   import org.moon.event.MoonEvent;
   
   public class CSWingView extends ACSBasicView
   {
      
      public function CSWingView()
      {
         super();
      }
      
      override protected function initData() : void
      {
         var itemVos:Array;
         var itemVo:ItemVo;
         var allvos:Array;
         var vos:Array;
         var len:int;
         var i:int;
         var vo:StrongerShowVo;
         var itemVoNum:int;
         var isFind:Boolean;
         var j:int;
         var configVo:WingVo;
         var inlays:Array;
         var targetId:Number;
         var iterator:IIterator = BagModelManager.getIns().wings.iterator;
         iterator.reset();
         itemVos = [];
         while(iterator.hasNext())
         {
            itemVo = iterator.next() as ItemVo;
            itemVos.push(itemVo);
         }
         itemVo = userVo.equipments.wing;
         if(itemVo)
         {
            itemVos.push(itemVo);
         }
         allvos = Unify.vos("StrongerShow");
         vos = [];
         len = int(allvos.length);
         i = 0;
         while(i < len)
         {
            vo = allvos[i];
            if(vo.part == "wing")
            {
               vos.push(vo);
            }
            i = i + 1;
         }
         vos.sort(function(param1:*, param2:*):int
         {
            return Number(param1.id.split("_")[1]) - Number(param2.id.split("_")[1]);
         });
         len = int(vos.length);
         itemVoNum = int(itemVos.length);
         i = 1;
         while(i < len)
         {
            isFind = false;
            vo = vos[i];
            j = 0;
            while(j < itemVoNum)
            {
               itemVo = itemVos[j];
               configVo = WingManager.getIns().getWingVo(itemVo.id,itemVo.level);
               if(configVo.originalWingId == vo.targetId)
               {
                  isFind = true;
                  this.datas.push(itemVo);
                  break;
               }
               j = j + 1;
            }
            if(!isFind)
            {
               itemVo = new ItemVo(vo.targetId,0);
               itemVo.level = 1;
               itemVo.part = vo.part;
               this.datas.push(itemVo);
            }
            i = i + 1;
         }
         itemVo = userVo.equipments.wing;
         if(itemVo)
         {
            inlays = itemVo.inlayInfo;
            if(inlays.length > 0)
            {
               inlays.sort(function(param1:*, param2:*):int
               {
                  return param2.configVo.quality - param1.configVo.quality;
               });
               targetId = Number(inlays[0].id);
            }
            else
            {
               targetId = Number(vos[0].targetId);
            }
            itemVo = new ItemVo(targetId,0);
            itemVo.part = "feather";
         }
         else
         {
            itemVo = new ItemVo(-1,0);
            itemVo.part = "feather";
         }
         this.datas.unshift(itemVo);
         createNumPage(this.datas.length);
      }
      
      override protected function onClickLeft(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         currLeftItem = param1.data as LeftItem;
         var _loc2_:Object = param1.data.param;
         var _loc4_:StrongerShowVo = _loc2_.vo;
         this.setShowVo(_loc4_);
         switch(_loc4_.resourcesType)
         {
            case 401:
               _loc3_ = CSManager.getIns().getWingInlay(PropBody(_loc2_.propBody));
               break;
            case 402:
               _loc3_ = CSManager.getIns().getWingStrong(PropBody(_loc2_.propBody));
         }
         if(_loc3_)
         {
            this.updateRightTop(_loc3_);
            this.selectLight(param1.data);
         }
         else
         {
            this.hideRight();
            this.cilckTip(0,_loc4_.describe2);
         }
      }
   }
}

