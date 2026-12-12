Pod::Spec.new do |s|
  s.name             = 'flutter_tts_plus'
  s.version          = '1.0.0'
  s.summary          = 'A Flutter text-to-speech plugin.'
  s.homepage         = 'https://github.com/ahmedashraf344/flutter_tts_plus'
  s.license          = { :type => 'MIT', :file => '../LICENSE' }
  s.author           = { 'Daniel Lutton' => 'eyedea32@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'flutter_tts_plus/Sources/flutter_tts_plus/**/*.swift'
  s.dependency 'FlutterMacOS'
  s.osx.deployment_target = '10.15'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.swift_version = '5.0'
end
