class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.9.0-beta.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.4/supabase_3.9.0-beta.4_darwin_arm64.tar.gz"
      sha256 "6cdee51bd9189d7905091ec3c97defcd59cc4d11fb78fc7d1d9d9e0a0f2da359"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.4/supabase_3.9.0-beta.4_darwin_amd64.tar.gz"
      sha256 "446461334158bf608858d320992e2aec37b366425a922fd8f39e76261b7dcdd8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.4/supabase_3.9.0-beta.4_linux_arm64.tar.gz"
      sha256 "1836edb6e8b3695c038347009b14785db19853233b5b5b309472391d62d359da"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.4/supabase_3.9.0-beta.4_linux_amd64.tar.gz"
      sha256 "b00b082035b787a3e08ce509636537b8415da47d7344e91a75a276f6aed7a340"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
