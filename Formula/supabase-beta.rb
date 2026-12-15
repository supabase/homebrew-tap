class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.19/supabase_3.7.0-beta.19_darwin_arm64.tar.gz"
      sha256 "de716a2788ed4c0f22f1e69ab3031f62268e524601a8a5a76ee9d699474c672e"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.19/supabase_3.7.0-beta.19_darwin_amd64.tar.gz"
      sha256 "011fb43e245c30d7760a83e10a8019b014b30abc3c07948fe950eef4809dbe96"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.19/supabase_3.7.0-beta.19_linux_arm64.tar.gz"
      sha256 "f8b2542a0de07f46d232aba5bfdcb0f308db9e6bd56c2ea2129c9aa93476b9ad"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.19/supabase_3.7.0-beta.19_linux_amd64.tar.gz"
      sha256 "11b918136bb3bc14cb53f0415f1f5a005c3e615da0a7da00bf3bd20397e74083"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
