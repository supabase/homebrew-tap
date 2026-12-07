class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.22"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.22/supabase_3.6.0-beta.22_darwin_arm64.tar.gz"
      sha256 "9137ee996c29852b45ff3cb355fb6f0d8a1b8c8dc722c1bf2b104066ff2e6dd4"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.22/supabase_3.6.0-beta.22_darwin_amd64.tar.gz"
      sha256 "62a716d44a343f058ce43619e324a1db28205048be714dc6cc38e14167eefa45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.22/supabase_3.6.0-beta.22_linux_arm64.tar.gz"
      sha256 "6139c4ed8b4ebdcec411e54c2858895fdcde3f52eca4cd6589cb482990f73775"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.22/supabase_3.6.0-beta.22_linux_amd64.tar.gz"
      sha256 "a02455b61d7e20abf2c8215a107c61733a820685d3fa0f98a7b1ab4246ce66f5"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
