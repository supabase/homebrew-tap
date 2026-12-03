class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.11/supabase_3.6.0-beta.11_darwin_arm64.tar.gz"
      sha256 "c7c317cc41ccbd2c1e0d0fa083f02e328b997de8f7d2857cbd45acb5b6239e24"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.11/supabase_3.6.0-beta.11_darwin_amd64.tar.gz"
      sha256 "4fee67a3038cd77cfa6e840398e98120c6d3df675e46af5c0c235425071577ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.11/supabase_3.6.0-beta.11_linux_arm64.tar.gz"
      sha256 "b52e45fa3bf9e0820052ad296c368515a3eb5364405a4ae239d07101a181e574"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.11/supabase_3.6.0-beta.11_linux_amd64.tar.gz"
      sha256 "63ea1ec81a1d20e6c8dad8960a34aa45d17306a54ae620fb398bd4fa612a38a8"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
