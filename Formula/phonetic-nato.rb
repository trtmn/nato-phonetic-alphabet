# frozen_string_literal: true

class PhoneticNato < Formula
  desc "CLI for the NATO phonetic alphabet – built with Click, Rich, and uv"
  homepage "https://github.com/trtmn/nato-phonetic-alphabet"
  url "file://#{Pathname.pwd}/dist/phonetic_nato-0.3.0.tar.gz"
  sha256 "ebbf865b4db7e38bd7721eaea9e6d305cd945335e4ceee5272ad83a15136e982"
  license "MIT"

  depends_on "python@3.11"
  depends_on "uv"

  def install
    system "uv", "pip", "install", "--no-deps", "dist/phonetic_nato-#{version}.tar.gz"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/phonetic --help")
  end
end
