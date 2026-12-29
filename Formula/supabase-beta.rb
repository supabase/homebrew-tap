class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.9.0-beta.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.5/supabase_3.9.0-beta.5_darwin_arm64.tar.gz"
      sha256 "eada844ecc1de2decb8828f94e6591682625fdf6a5ed74a741095bda8f070867"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.5/supabase_3.9.0-beta.5_darwin_amd64.tar.gz"
      sha256 "9177ca61a4b0a635c9a5cdfdf1641f320df9af34cc423133af79c53d11364083"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.5/supabase_3.9.0-beta.5_linux_arm64.tar.gz"
      sha256 "55e93688c5ba04ed3139cd35f75e227302ed8e0502be0bb2bc99707a1180367f"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.5/supabase_3.9.0-beta.5_linux_amd64.tar.gz"
      sha256 "f0c642e3a7b7dc1a6cbf02905bb6b70d198c6b971de50338ec9ff7c2b74e241a"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
