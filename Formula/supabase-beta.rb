class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.9.0-beta.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.9/supabase_3.9.0-beta.9_darwin_arm64.tar.gz"
      sha256 "194a33cabe2f83036970a2ca8258e15e45750091e906f61c4779bc06b9fbd578"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.9/supabase_3.9.0-beta.9_darwin_amd64.tar.gz"
      sha256 "5883c86d238248346a78dfedd064f9a3d5f11145bbfce5ed31657de8fc467eaf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.9/supabase_3.9.0-beta.9_linux_arm64.tar.gz"
      sha256 "ad7b31c48a9cb7562dea9f4f54d3752d57bd0eb2bf5959cd820ce09efbfa1fd2"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.9/supabase_3.9.0-beta.9_linux_amd64.tar.gz"
      sha256 "d5b3eaa359a75972616caaff31bb41202d9c0f60b02554cf735bca980a7e894c"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
