class Supabase < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0/supabase_3.7.0_darwin_arm64.tar.gz"
      sha256 "6894dde339ba4b4217a1b6d2336c5cae5d6af0bf632eef1288e503ae19b40ee7"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0/supabase_3.7.0_darwin_amd64.tar.gz"
      sha256 "63010d0833a76479addfc65ed63ea2aecd9a9c9d37d3f057ad94198dc589ca49"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0/supabase_3.7.0_linux_arm64.tar.gz"
      sha256 "98d9d1c94236349feb9b160625249077d759d66ea79ecadcceec77a493b6b5f3"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0/supabase_3.7.0_linux_amd64.tar.gz"
      sha256 "d2e87eaf79f96dce47c3fbfb116e0e83afdd8d4bc8c5ef83261d4eb074e6b3c1"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
