class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.15/supabase_3.6.0-beta.15_darwin_arm64.tar.gz"
      sha256 "cbe150d6d27196c3aa23c736e1a5ca01536e1450ed3d935be6cc64656d34d7f8"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.15/supabase_3.6.0-beta.15_darwin_amd64.tar.gz"
      sha256 "57e760c5012994c3c4018508c43c66f342172efc817e5f5654cc274634cd49d6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.15/supabase_3.6.0-beta.15_linux_arm64.tar.gz"
      sha256 "afed8c9ece945984fe9256ec048e88f5b4349d81a63607829a3a6b0affd191da"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.15/supabase_3.6.0-beta.15_linux_amd64.tar.gz"
      sha256 "0c756ce1241bd84a977bd690aaff10c5b3ebf96286673fb6f71d221540415fab"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
