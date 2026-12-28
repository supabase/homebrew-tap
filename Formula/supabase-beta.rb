class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.9.0-beta.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.3/supabase_3.9.0-beta.3_darwin_arm64.tar.gz"
      sha256 "24199ca786a88de5ec90428e0cdf67cf44c2a77330bdf26d90a383912c399560"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.3/supabase_3.9.0-beta.3_darwin_amd64.tar.gz"
      sha256 "a5e02797eb5203163f7fdb9cd0d4df75a75515dfbfebed8bb98ed2375f883225"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.3/supabase_3.9.0-beta.3_linux_arm64.tar.gz"
      sha256 "db7f43ca88579235bb86abb0d7ea9af57388021e8850380234d07c87e54e221d"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.3/supabase_3.9.0-beta.3_linux_amd64.tar.gz"
      sha256 "b048e8973356fa3eece4efdeb096b97fa29b6569ac1970481e2db6dc8aa934ba"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
