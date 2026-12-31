class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.9.0-beta.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.8/supabase_3.9.0-beta.8_darwin_arm64.tar.gz"
      sha256 "639eef2346c1c2d0524d77e2fa0376711c1c2bd0bdd677abf276409cdbd797c1"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.8/supabase_3.9.0-beta.8_darwin_amd64.tar.gz"
      sha256 "d3efd949ad505355842b1de40175ac3ea3f508a1b1b771be76dc7b7e958466d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.8/supabase_3.9.0-beta.8_linux_arm64.tar.gz"
      sha256 "85968c7db7a855ff760b4e875537f74a67649a69d610ee26c61c4d91e9fe41b1"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.8/supabase_3.9.0-beta.8_linux_amd64.tar.gz"
      sha256 "f538e666febc6cbc60bc362599b0e8e29c96fdb848b0968d6f72507ef388b9ff"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
