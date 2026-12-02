class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.1/supabase_3.6.0-beta.1_darwin_arm64.tar.gz"
      sha256 "74eee97a855958fab49327e3a22629ee66a833d80016d12a6e44c767affe1495"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.1/supabase_3.6.0-beta.1_darwin_amd64.tar.gz"
      sha256 "2e663e2d994a37e33b164ad37f088fd2e6db34e16daa9dfa2ead8993e2be786a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.1/supabase_3.6.0-beta.1_linux_arm64.tar.gz"
      sha256 "be1af8e4923d838292fce3ce892b99d9b0be78fd365d263d924f96181ecaf916"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.1/supabase_3.6.0-beta.1_linux_amd64.tar.gz"
      sha256 "301bbc376aea2bfb390db7acd43bec833881ddd6eecb541c14b781900bfffad3"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
