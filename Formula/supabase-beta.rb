class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.8/supabase_3.7.0-beta.8_darwin_arm64.tar.gz"
      sha256 "1c43001dd12c5a2478696943cc7f755723c97730942f1ded01f66befc010321a"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.8/supabase_3.7.0-beta.8_darwin_amd64.tar.gz"
      sha256 "00e33f9c9531e896bcf92c8c17647f5453fc032cb9ee62a70d98fb6a0f97234d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.8/supabase_3.7.0-beta.8_linux_arm64.tar.gz"
      sha256 "6b2d1ce40b933d5c2611749df63124c9dcfdcc46bf244dc3dd51c6427a4de269"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.8/supabase_3.7.0-beta.8_linux_amd64.tar.gz"
      sha256 "373f2164f4cfccf26cc56bb871357a1b6ee1435f07e72f67837c17c9cbaa053c"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
