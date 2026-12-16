package com.wdcgame.frame
{
   import com.wdcgame.utils.Debug;
   import flash.utils.getQualifiedClassName;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MediatorBase extends Mediator
   {
      
      public function MediatorBase(param1:String, param2:Object)
      {
         if(param1 == null)
         {
            param1 = getQualifiedClassName(this);
         }
         super(param1,param2);
      }
      
      override public function onRemove() : void
      {
         try
         {
            getViewComponent().Destroy();
         }
         catch(error:Error)
         {
            Debug.Log("onRemove",error,this);
         }
      }
   }
}

