class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.35"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.35/supabase_3.6.0-beta.35_darwin_arm64.tar.gz"
      sha256 "f4538669cbcf7d47adf01d022aa8308d02d2cc0992e463cd8b7d1cdb76e1bab9"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.35/supabase_3.6.0-beta.35_darwin_amd64.tar.gz"
      sha256 "4e6372bfc3a5b12c9097369d63085853cc54437d2b7ac6eb4d3e47d483e49537"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.35/supabase_3.6.0-beta.35_linux_arm64.tar.gz"
      sha256 "75017bb434e74f3b52ea07e5d9b084b9b46f3df1dae128a776d23f6df75c0ea9"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.35/supabase_3.6.0-beta.35_linux_amd64.tar.gz"
      sha256 "4702801ac636cf365c1ee8e7fc5e3b40808eeee5c781ae8c7317dafef7c53e22"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
