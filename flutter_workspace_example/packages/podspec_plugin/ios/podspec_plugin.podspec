Pod::Spec.new do |s|
  s.name             = 'podspec_plugin'
  s.version          = '0.0.1'
  s.summary          = 'Plugin that ships only a podspec.'
  s.homepage         = 'https://github.com/arxdeus/xcross_examples'
  s.license          = { :type => 'MIT' }
  s.author           = 'xcross'
  s.source           = { :path => '.' }
  s.source_files     = 'Classes/**/*.{h,m}'
  s.public_header_files = 'Classes/**/*.h'
  s.dependency 'Flutter'
  s.platform = :ios, '15.0'
  s.pod_target_xcconfig = { 'GCC_PREPROCESSOR_DEFINITIONS' => '$(inherited) PLUGIN_NAME=\"podspec_plugin\"' }
end
