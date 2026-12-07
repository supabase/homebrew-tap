class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.21"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.21/supabase_3.6.0-beta.21_darwin_arm64.tar.gz"
      sha256 "b065ce5b2689d57d435e16da2241cd0cd9938a7be324d3678ebfce14ddb66967"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.21/supabase_3.6.0-beta.21_darwin_amd64.tar.gz"
      sha256 "45cc60df00a0921c157829167ee2dd7ed4610f33ec19e86cf503761e30598eab"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.21/supabase_3.6.0-beta.21_linux_arm64.tar.gz"
      sha256 "5032a0fe410e8c28a86449401e6e02ee1b8e5f7199981e5c2ff055102665dc86"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.21/supabase_3.6.0-beta.21_linux_amd64.tar.gz"
      sha256 "3dde276e20c1c626caff4a9405f73f6ad1f4d72c2ddb085a64ed245e0ddaf5b3"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
