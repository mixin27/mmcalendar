#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint backup_folder.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'backup_folder'
  s.version          = '0.1.0'
  s.summary          = 'A picked folder for automatic backups.'
  s.description      = <<-DESC
A folder the person picks once, kept as a security-scoped bookmark, and the files in it.
                       DESC
  s.homepage         = 'https://github.com/mixin27/mmcalendar'
  s.license          = { :type => 'MIT' }
  s.author           = { 'Kyaw Zayar Tun' => 'https://github.com/mixin27' }
  s.source           = { :path => '.' }
  s.source_files = 'backup_folder/Sources/backup_folder/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'

  # If your plugin requires a privacy manifest, for example if it uses any
  # required reason APIs, update the PrivacyInfo.xcprivacy file to describe your
  # plugin's privacy impact, and then uncomment this line. For more information,
  # see https://developer.apple.com/documentation/bundleresources/privacy_manifest_files
  # s.resource_bundles = {'backup_folder_privacy' => ['backup_folder/Sources/backup_folder/PrivacyInfo.xcprivacy']}
end
