# Generated from the exact release archive; do not overwrite public versioned artifacts.
Pod::Spec.new do |s|
  s.name = 'RanaMapsSDK'
  s.version = '0.5.0'
  s.summary = 'Rana Maps native SDK and its internal rendering runtime.'
  s.homepage = 'https://developers.ranamaps.com'
  s.license = { :type => 'Proprietary', :file => 'LICENSE.md' }
  s.author = { 'Rana Maps' => 'https://ranamaps.com' }
  s.source = { :http => 'https://assets.ranamaps.com/sdk/ios/0.5.0/RanaMapsNative-0.5.0.zip', :sha256 => '92fb7bfc279c8dcf72e39a01ae2587e6163116273e2ca0b8bfb740491a763355' }
  s.platform = :ios, '17.0'
  s.vendored_frameworks = '*.xcframework'
  s.preserve_paths = 'NOTICES.md', 'LICENSE.md'
end
