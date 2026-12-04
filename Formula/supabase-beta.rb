class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.16/supabase_3.6.0-beta.16_darwin_arm64.tar.gz"
      sha256 "c89dc05a90b2f35f185aa0a89b333abe9e473d19e39b0918dc2c93e685cec445"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.16/supabase_3.6.0-beta.16_darwin_amd64.tar.gz"
      sha256 "c95715e38b0681221dc1357e6bbcbe506c0f78048ea60e02b065d97bb323aa32"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.16/supabase_3.6.0-beta.16_linux_arm64.tar.gz"
      sha256 "a6ef60ef477feb83952fe93e47a489dc3a66263b0cdc1910bc753bf6319f508d"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.16/supabase_3.6.0-beta.16_linux_amd64.tar.gz"
      sha256 "221c10019bd98ffa639f0ec645b450e21d8d10b362bb324451fdd164844e01a4"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
