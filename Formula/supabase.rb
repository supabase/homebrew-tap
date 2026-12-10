class Supabase < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0/supabase_3.6.0_darwin_arm64.tar.gz"
      sha256 "419ca2ac42fdac3eef5a3474a4c6d0c1786e6d533c2f60604ed68b3e9b9df9fc"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0/supabase_3.6.0_darwin_amd64.tar.gz"
      sha256 "a7bead32c02dfca7cbe29ed283e1b3ee594ae7f4f03795deaafe6ef504c8f1e0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0/supabase_3.6.0_linux_arm64.tar.gz"
      sha256 "94741f3afa5c9329941173cf8f83861939a10b95712050dd50370118f05a54fd"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0/supabase_3.6.0_linux_amd64.tar.gz"
      sha256 "cbba6a39960ff3b4ca8c8052c0ae41dd150d15f0fa50fe1d86e29e2e96890327"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
