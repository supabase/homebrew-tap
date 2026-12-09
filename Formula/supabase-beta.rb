class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.34"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.34/supabase_3.6.0-beta.34_darwin_arm64.tar.gz"
      sha256 "9ebd730102991c5bf9d6471c318a8fd23489c52beabc5e271507028b05824d33"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.34/supabase_3.6.0-beta.34_darwin_amd64.tar.gz"
      sha256 "f721dc73e26e67ebf077b15e44978024351af02a6ca71acbe37c2da323ada0de"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.34/supabase_3.6.0-beta.34_linux_arm64.tar.gz"
      sha256 "5a934ee0ae9c56ac447f2630be40101e71941790468d9ab590c740ad57d55d03"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.34/supabase_3.6.0-beta.34_linux_amd64.tar.gz"
      sha256 "e1796fd4047bf46817f7747ffb69a26552ceeb63a4fb95cfe8e902c21023539a"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
