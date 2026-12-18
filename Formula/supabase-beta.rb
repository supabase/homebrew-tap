class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.5/supabase_3.8.0-beta.5_darwin_arm64.tar.gz"
      sha256 "addac25d88943f2a20c94815dddb99d861cfecc23de7352aeecb8dc0e59f28f9"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.5/supabase_3.8.0-beta.5_darwin_amd64.tar.gz"
      sha256 "8c94a27d99de539404f331fb1cfdc02157add4b8436ec4c9f0e09afaaad6ca8f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.5/supabase_3.8.0-beta.5_linux_arm64.tar.gz"
      sha256 "f6702954c59ee7fbd382b83419639b0cac78d6013a706ce16b40108cb6e703ec"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.5/supabase_3.8.0-beta.5_linux_amd64.tar.gz"
      sha256 "c34354899b03956e956bc82466189c0dcb36d76b0bc4b843ea3c5a3a8e9dec32"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
