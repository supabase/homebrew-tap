class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.12/supabase_3.6.0-beta.12_darwin_arm64.tar.gz"
      sha256 "21097327bf13b04c7a4c84d4c2713b13dd3fb6a0d0594e26e8bd20ec04ebc3cb"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.12/supabase_3.6.0-beta.12_darwin_amd64.tar.gz"
      sha256 "695c61c2ee9238b5cdd91e7f4eb04963c9885265aba932605078de769457679d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.12/supabase_3.6.0-beta.12_linux_arm64.tar.gz"
      sha256 "a38309ae5f6fb0e631038a425a99cd42ba2fd2507ebaf1a76fc903ecf58a2bc6"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.12/supabase_3.6.0-beta.12_linux_amd64.tar.gz"
      sha256 "d5265b326b93f2c0d8c5e51900dcfccdc1b5f8639d5a6d7f4150b9955549a1b4"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
