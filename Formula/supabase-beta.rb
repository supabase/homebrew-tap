class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.10/supabase_3.6.0-beta.10_darwin_arm64.tar.gz"
      sha256 "b791cbbb123f3a4c3c66bfd959290368f51442ed7c5b094d6a997cccf5cd436e"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.10/supabase_3.6.0-beta.10_darwin_amd64.tar.gz"
      sha256 "f47149cbab70b71b49e00acd828cd4eb431e6ae2ee4fbd329f8ff1bb54b822dd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.10/supabase_3.6.0-beta.10_linux_arm64.tar.gz"
      sha256 "8fb8dea327b94b898eb3194823243c0656e6193daa2a1b7a615aa0ad41d39460"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.10/supabase_3.6.0-beta.10_linux_amd64.tar.gz"
      sha256 "a723694262bcf442fe30b320b33ffa0f988dcb847efdfa4375ec047d9c64562a"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
