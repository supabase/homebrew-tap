class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.26"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.26/supabase_3.6.0-beta.26_darwin_arm64.tar.gz"
      sha256 "36f587675619bca9474c2060fd41ec64c036e0f038de432bc9624fcfff498bef"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.26/supabase_3.6.0-beta.26_darwin_amd64.tar.gz"
      sha256 "fb05e0f7b32d38ae264c47ebdd7d37210ca7054efd467b67257551a09012a13b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.26/supabase_3.6.0-beta.26_linux_arm64.tar.gz"
      sha256 "afd588b2e8ef2b303fde5b1cf4b1496fb42f67f29ddc72361a694475f9470690"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.26/supabase_3.6.0-beta.26_linux_amd64.tar.gz"
      sha256 "3957b88990233a98eedb7f070d554e6940fda9c77cd356ccff364d6642f89ad0"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
