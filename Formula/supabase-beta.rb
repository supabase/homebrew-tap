class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.31"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.31/supabase_3.7.0-beta.31_darwin_arm64.tar.gz"
      sha256 "c7f721982ccb015170120e4b21836d6a2b61dfc1f93f6ec9599da8b52b73acda"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.31/supabase_3.7.0-beta.31_darwin_amd64.tar.gz"
      sha256 "83453dbf193637682bcc4f55d94ef440c69c20c824e7600f63eff42b66a39489"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.31/supabase_3.7.0-beta.31_linux_arm64.tar.gz"
      sha256 "649c4f82992c8f52c8a647b5ec91aff4fd10616c32a8efec4e10ffa2c2341447"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.31/supabase_3.7.0-beta.31_linux_amd64.tar.gz"
      sha256 "023fa36ac916f315c9f8485c99a943142c3ea5c2f12508d14a5004d96886d49e"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
