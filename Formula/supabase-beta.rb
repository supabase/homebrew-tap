class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.18/supabase_3.6.0-beta.18_darwin_arm64.tar.gz"
      sha256 "238f934460228a545ee380249d3d950bb6e648861bbb66094183333a763cf5b3"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.18/supabase_3.6.0-beta.18_darwin_amd64.tar.gz"
      sha256 "d39f12e1473367f48089bf96ec04eb823c71994a6c737e2dcd9e71e5ea898548"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.18/supabase_3.6.0-beta.18_linux_arm64.tar.gz"
      sha256 "97fcf5c84d97b9908731d5ee818d1554e69aa953bdd53feef4abae3aea2c67c0"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.18/supabase_3.6.0-beta.18_linux_amd64.tar.gz"
      sha256 "5c1983b8ca0638bdb64baf942029ccb34f88d11497d4b69a243a0894d41100e1"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
