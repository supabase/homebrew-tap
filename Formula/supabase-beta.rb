class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.25"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.25/supabase_3.7.0-beta.25_darwin_arm64.tar.gz"
      sha256 "67a1a5265c32fb7c87376617e62df056fb80fa578adf2ae139b9f5d1c9998e5e"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.25/supabase_3.7.0-beta.25_darwin_amd64.tar.gz"
      sha256 "88627e98efc03c6d494d3dd5e1c64bdfd925fa8c7d517a6d70e3eaff744ea88b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.25/supabase_3.7.0-beta.25_linux_arm64.tar.gz"
      sha256 "5eb57b9e6f2a86726d98e62a366cfc234b29eea272c70fc31e05820c5c439b83"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.25/supabase_3.7.0-beta.25_linux_amd64.tar.gz"
      sha256 "ddf1649de08c17265a7f1a64a8df036b82e6c2925d0e12a2c2343fe18742c900"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
