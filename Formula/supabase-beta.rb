class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.4/supabase_3.8.0-beta.4_darwin_arm64.tar.gz"
      sha256 "81f64b20f0c74ca433a6558ab4309760d1f094fb33e2662158e357029fff74a7"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.4/supabase_3.8.0-beta.4_darwin_amd64.tar.gz"
      sha256 "43df251daef12f8cfdab69d4edcb95151774d4c7d3609c72c6955456129f71b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.4/supabase_3.8.0-beta.4_linux_arm64.tar.gz"
      sha256 "0c75b686eadb7aa6891cf75332b826537789e6f4efbc45ab2894655c5eb18a73"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.4/supabase_3.8.0-beta.4_linux_amd64.tar.gz"
      sha256 "0c00c0ab3f2da3f26e6160445228308e44c902748aced8216f7037d66b01b5f1"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
