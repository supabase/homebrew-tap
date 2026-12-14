class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.12/supabase_3.7.0-beta.12_darwin_arm64.tar.gz"
      sha256 "b17dccf12557148dbc63e45f7ae3ce3f5476f0f64f936ab410952697d35b3619"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.12/supabase_3.7.0-beta.12_darwin_amd64.tar.gz"
      sha256 "c71076565294d4808496b87eade21a2976fa76d4e5864f652e1e0ca1663c060d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.12/supabase_3.7.0-beta.12_linux_arm64.tar.gz"
      sha256 "7bf767bf640075379a6cc33050945592b480af58d9cd958f9d105cb2e7677389"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.12/supabase_3.7.0-beta.12_linux_amd64.tar.gz"
      sha256 "5953440c9c18330bab4380ddbb5dbbb88511ff5a60e3e7006086b5c3d6e01bbb"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
