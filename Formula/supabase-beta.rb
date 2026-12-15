class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.21"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.21/supabase_3.7.0-beta.21_darwin_arm64.tar.gz"
      sha256 "7408501cdc998d8759400358f6fcb535947f404acec34b99007f9ddcc71b0d6b"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.21/supabase_3.7.0-beta.21_darwin_amd64.tar.gz"
      sha256 "bab2f366a02ca6e75073d19693ef4e5d94c5d0a9a3c9df9a74c8fe5991e3819c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.21/supabase_3.7.0-beta.21_linux_arm64.tar.gz"
      sha256 "e75069fc6c366f03ca11092c66477bfac9b051b38a51a3f19c4ad794a872dd2b"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.21/supabase_3.7.0-beta.21_linux_amd64.tar.gz"
      sha256 "6613e63cfa3469b3653171db56df31daffb40359d5f399f9ae19f6a4c021067f"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
