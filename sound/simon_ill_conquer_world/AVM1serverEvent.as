class AVM1serverEvent
{
   var _command;
   var _param;
   var target;
   static var EVENT_COMMAND_RECEIVED = "command_received";
   var type = "command_received";
   function AVM1serverEvent(target, command, param)
   {
      this.target = target;
      this._command = command;
      this._param = param;
   }
   function getCommand()
   {
      return this._command;
   }
   function setCommand(value)
   {
      this._command = value;
   }
   function getParam()
   {
      return this._param;
   }
   function setParam(value)
   {
      this._param = value;
   }
}
