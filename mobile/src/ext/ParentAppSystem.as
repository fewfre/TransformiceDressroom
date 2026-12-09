package ext
{
	import flash.filesystem.File;
	import flash.filesystem.FileStream;
	import flash.media.CameraRoll;
	import flash.permissions.PermissionStatus;

	// Android (AIR) override of `src/ext/ParentAppSystem.as`.
	// `mobile/build.sh` puts `mobile/src` before `src` on the source path, so this class shadows the
	// desktop/web stub and the shared code (e.g. FewfDisplayUtils.saveImageDataToDevice) sees real
	// AIR mobile classes. Nothing under `src/` needs to change for the desktop build.
	public class ParentAppSystem
	{
		public static function getCameraRollClass() : Class { return CameraRoll; }
		public static function getFileClass() : Class { return File; }
		public static function getFileStreamClass() : Class { return FileStream; }
		public static function getPermissionStatusClass() : Class { return PermissionStatus; }
	}
}
