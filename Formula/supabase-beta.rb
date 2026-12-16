class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.27"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.27/supabase_3.7.0-beta.27_darwin_arm64.tar.gz"
      sha256 "a843af836889724da99280db277f646c4a88298d8d1a96400047d5920e8ea59a"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.27/supabase_3.7.0-beta.27_darwin_amd64.tar.gz"
      sha256 "07c1dc381c743ebc745d2826c6c0222f2adc7875724db09d2565f351cd9b1e7d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.27/supabase_3.7.0-beta.27_linux_arm64.tar.gz"
      sha256 "8e09f40f6c98279eeadd496ac1995c0196ddf26c943912c8aecdfdc43c65e11a"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.27/supabase_3.7.0-beta.27_linux_amd64.tar.gz"
      sha256 "b164e8406bb615faf3b00c44a36683fd6b3f5927379166b639156636878683a1"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
