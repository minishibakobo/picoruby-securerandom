# picoruby-securerandom: CRubyの標準添付ライブラリSecureRandomのPicoRuby版(サブセット)。
# CRubyのSecureRandomがOSの乱数(`Random.urandom`)から取るのと同じく、PicoRubyの
# `Random.urandom`(picoruby-random。POSIXではOS、マイコンではそのハードウェア)から取る。
MRuby::Gem::Specification.new("picoruby-securerandom") do |spec|
  spec.license = "MIT"
  spec.author = "bash0C7"
  spec.summary = "SecureRandom for PicoRuby"
  spec.add_dependency "picoruby-random"
end
