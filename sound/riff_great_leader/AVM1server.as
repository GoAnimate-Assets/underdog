class AVM1server
{
   var _intervalID;
   var _server;
   var dispatchEvent;
   static var INTERFACE_COMMAND_FROM_AVM1 = "_x";
   static var INTERFACE_COMMAND_FROM_AVM2 = "_y";
   static var INTERFACE_PARAM_FROM_AVM1 = "_xscale";
   static var INTERFACE_PARAM_FROM_AVM2 = "_yscale";
   static var INTERFACE_PARAM_SCALE_FACTOR = 100;
   static var COMMAND_NULL = 0;
   static var POLLING_INTERVAL = 55.55555555555555;
   function AVM1server()
   {
   }
   function startServer(interfaceMC)
   {
      this._server = interfaceMC;
      this._intervalID = setInterval(this,"pollCommand",AVM1server.POLLING_INTERVAL);
      mx.events.EventDispatcher.initialize(this);
      trace("server start for _root = " + _root);
   }
   function stopServer()
   {
      trace("server stop");
      this._server = null;
      clearInterval(this._intervalID);
   }
   function pollCommand()
   {
      var _loc2_;
      if(this._server[AVM1server.INTERFACE_COMMAND_FROM_AVM2] != AVM1server.COMMAND_NULL)
      {
         trace("Command polled. command: " + this._server[AVM1server.INTERFACE_COMMAND_FROM_AVM2] + " | param: " + this._server[AVM1server.INTERFACE_PARAM_FROM_AVM2]);
         _loc2_ = new AVM1serverEvent(this,this._server[AVM1server.INTERFACE_COMMAND_FROM_AVM2],this._server[AVM1server.INTERFACE_PARAM_FROM_AVM2] / AVM1server.INTERFACE_PARAM_SCALE_FACTOR);
         this.dispatchEvent(_loc2_);
      }
      this._server[AVM1server.INTERFACE_COMMAND_FROM_AVM2] = AVM1server.COMMAND_NULL;
   }
   function sendCommand(command, param)
   {
      trace("start to send command in avm1. command: " + command);
      this._server[AVM1server.INTERFACE_COMMAND_FROM_AVM1] = command;
      this._server[AVM1server.INTERFACE_PARAM_FROM_AVM1] = param * AVM1server.INTERFACE_PARAM_SCALE_FACTOR;
      trace("command sent in avm1. command: " + this._server[AVM1server.INTERFACE_COMMAND_FROM_AVM1] + " | param: " + this._server[AVM1server.INTERFACE_PARAM_FROM_AVM1]);
   }
}
