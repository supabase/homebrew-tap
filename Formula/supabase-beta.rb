class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.29/supabase_3.6.0-beta.29_darwin_arm64.tar.gz"
      sha256 "eaf01f08488d34a2311bf27fd255248104cf642f0b7fe6637a8f9f32360b00f9"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.29/supabase_3.6.0-beta.29_darwin_amd64.tar.gz"
      sha256 "aae191beae827181fbc918edb1256fde3596cfcc7848e1335ba26fafa81a5d2b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.29/supabase_3.6.0-beta.29_linux_arm64.tar.gz"
      sha256 "24ba22a61afe7d31e67549dec06c2ce6c8c13f6100bc66f1bf4efbf744bc76a1"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.29/supabase_3.6.0-beta.29_linux_amd64.tar.gz"
      sha256 "7d4c6b139c2ecb0fc6204342dd9f5252ffe30049096d3f2f410ce46476e32abe"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
