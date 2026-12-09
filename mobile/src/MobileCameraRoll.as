package
{
	import com.fewfre.utils.Fewf;
	import flash.display.BitmapData;
	import flash.events.ErrorEvent;
	import flash.events.Event;
	import flash.events.PermissionEvent;
	import flash.media.CameraRoll;
	import flash.permissions.PermissionStatus;

	// Drop-in for the subset of `flash.media.CameraRoll` used by FewfDisplayUtils.saveImageDataToDevice:
	// `static supportsAddBitmapData` and `new X().addBitmapData(bitmapData)`.
	// Android requires the permission to be requested at runtime first (otherwise Error #3800).
	public class MobileCameraRoll
	{
		public static function get supportsAddBitmapData() : Boolean { return CameraRoll.supportsAddBitmapData; }
		
		private var _roll : CameraRoll = new CameraRoll();
		
		public function addBitmapData(pData:BitmapData) : void {
			_roll.addEventListener(Event.COMPLETE, function(e:Event):void { /* saved to gallery */ });
			_roll.addEventListener(ErrorEvent.ERROR, function(e:ErrorEvent):void { _report("Could not save image: " + e.text); });
			
			if(CameraRoll.permissionStatus == PermissionStatus.GRANTED) { _roll.addBitmapData(pData); return; }
			
			_roll.addEventListener(PermissionEvent.PERMISSION_STATUS, function(e:PermissionEvent):void {
				if(e.status == PermissionStatus.GRANTED) { _roll.addBitmapData(pData); }
				else { _report("Storage permission was denied, so the image could not be saved."); }
			});
			try { _roll.requestPermission(); } catch(err:Error) { _report(err.message); }
		}
		
		private function _report(pMsg:String) : void {
			Fewf.dispatcher.dispatchEvent(new ErrorEvent(ErrorEvent.ERROR, false, false, pMsg));
		}
	}
}
