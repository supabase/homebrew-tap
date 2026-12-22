class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.18/supabase_3.8.0-beta.18_darwin_arm64.tar.gz"
      sha256 "23691ccc89032ee33c0a52db98e336c63c7415e5f67eefb679a79e273a9cb9d7"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.18/supabase_3.8.0-beta.18_darwin_amd64.tar.gz"
      sha256 "0768abc982407d5f794ba8f974e316bb1fcac23d408267bd5e2c656ef04f8034"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.18/supabase_3.8.0-beta.18_linux_arm64.tar.gz"
      sha256 "e9b295f676b84bff2c42e03a3d4c0b5d02c5a87a5766fdefc11c8df4ba2cd078"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.18/supabase_3.8.0-beta.18_linux_amd64.tar.gz"
      sha256 "152c2789b703c019cb4a716b70a0c99ec1fa3f8dc4ded2a4c340f2bd0273fa4f"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
