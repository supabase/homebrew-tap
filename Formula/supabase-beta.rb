class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.20/supabase_3.6.0-beta.20_darwin_arm64.tar.gz"
      sha256 "50a8045a45ab63d4a27822b4b6ae44fda2d783974d85bb38be89b57a4a22e611"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.20/supabase_3.6.0-beta.20_darwin_amd64.tar.gz"
      sha256 "e47158dfda4ca570072ddbdd5eafe11ceee4984041378fc6ab3dcf5c610ae2b8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.20/supabase_3.6.0-beta.20_linux_arm64.tar.gz"
      sha256 "743dae7f037278a7d712f38a926b6808b4e0cd0539555387a9326704d604cddd"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.20/supabase_3.6.0-beta.20_linux_amd64.tar.gz"
      sha256 "027d28855bafd2d150851aeaf4470592a87501fd26910158293225f1c2646340"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
