class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.20/supabase_3.7.0-beta.20_darwin_arm64.tar.gz"
      sha256 "667f12a6661140dc14ec03bccf72f7371cb527ca5dc9a45a1376585b44ddbe8a"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.20/supabase_3.7.0-beta.20_darwin_amd64.tar.gz"
      sha256 "3c201daafbba83f7d71aec160b6561241bfc62885fd2f019a1b1c916581bf928"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.20/supabase_3.7.0-beta.20_linux_arm64.tar.gz"
      sha256 "e3fbf22b06e5ce7cf444a085231207043c94f5d2049697f5ed058f7e7b971096"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.20/supabase_3.7.0-beta.20_linux_amd64.tar.gz"
      sha256 "6966abee9b59186d5f48ec46700a3f3567cd6aad0034895e4552206bd7b1111e"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
