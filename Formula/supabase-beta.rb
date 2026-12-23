class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.9.0-beta.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.2/supabase_3.9.0-beta.2_darwin_arm64.tar.gz"
      sha256 "053203d3452e94b7ec4486dd71598af72aeeaedb8295342e24c387dc78ee1bb9"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.2/supabase_3.9.0-beta.2_darwin_amd64.tar.gz"
      sha256 "4b9172f814e9b5908f43187bc7a07d7a3cc4feb98feb1a97c82e956f44aebc99"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.2/supabase_3.9.0-beta.2_linux_arm64.tar.gz"
      sha256 "95d2828714e851992b38b4ca7a77934db53526a8b716d16b869cc5bd52dd0c47"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.2/supabase_3.9.0-beta.2_linux_amd64.tar.gz"
      sha256 "d4d85e473eda613bc55c93e5c893d3cd5ceba5c6817214d3c6699860c93e3163"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
