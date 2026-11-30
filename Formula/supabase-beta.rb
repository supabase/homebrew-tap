class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.8/supabase_3.5.0-beta.8_darwin_arm64.tar.gz"
      sha256 "45a3a578d342a3e7b5048423cc03f6bd11d33b1cca8f81cd2f1f4fa7b8c1ff88"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.8/supabase_3.5.0-beta.8_darwin_amd64.tar.gz"
      sha256 "585c2850c7bb4db2f6b8cd78493d862109d4aacfae1c56e6fba39c2f3770b095"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.8/supabase_3.5.0-beta.8_linux_arm64.tar.gz"
      sha256 "373e97812654334dcab42f14f912ec04a69ecd067adee1370e1ad12ef0c5020b"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.8/supabase_3.5.0-beta.8_linux_amd64.tar.gz"
      sha256 "d802fa60c29b98b8ecc398d8a8da456d5d2ae811fb94ecad359fad2e3365976c"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
