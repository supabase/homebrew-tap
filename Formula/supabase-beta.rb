class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.23/supabase_3.7.0-beta.23_darwin_arm64.tar.gz"
      sha256 "b933e610bfa3344fa9405b28290588348d6f534f9df9174fe4cbb5f33b13e220"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.23/supabase_3.7.0-beta.23_darwin_amd64.tar.gz"
      sha256 "73bd16106fb4509068287f0c4f04c520817212877edf04a83f9e641f996d3ab5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.23/supabase_3.7.0-beta.23_linux_arm64.tar.gz"
      sha256 "f4ec1ece73642f5f96a988b26b32b1948ee2ce7fb0470eb2a3908c60d5bae67c"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.23/supabase_3.7.0-beta.23_linux_amd64.tar.gz"
      sha256 "7a52fc9d824cf979d87ced16f87ec720a198e966382efab72dd0f0bc45060da9"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
