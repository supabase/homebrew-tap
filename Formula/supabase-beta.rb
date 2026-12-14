class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.15/supabase_3.7.0-beta.15_darwin_arm64.tar.gz"
      sha256 "3fecb6421ecbb8a01c345bc28f7d17aa530c478a154a8b483ee18fbd9232c373"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.15/supabase_3.7.0-beta.15_darwin_amd64.tar.gz"
      sha256 "4b73bbd273c1896cbdab070e7d5d391e75a724c3f500cd8132d7209585ee6dbe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.15/supabase_3.7.0-beta.15_linux_arm64.tar.gz"
      sha256 "1aac6fb03fe5e977702589e5e43f151fd4f271dbc026fefc4ed6445eef2493d4"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.15/supabase_3.7.0-beta.15_linux_amd64.tar.gz"
      sha256 "fa649ac3ce5625eecd286f482eca4aedf8d46787d5c02aba6def7dd1f446ead0"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
