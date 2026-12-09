class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.38"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.38/supabase_3.6.0-beta.38_darwin_arm64.tar.gz"
      sha256 "de7f460776d7fd798ff392aa0f6f4ef39b3d82f9842f1ff5a58de73a870a4288"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.38/supabase_3.6.0-beta.38_darwin_amd64.tar.gz"
      sha256 "544d39054be4721980c77ac4307d3ceaffba64fb828040c2c35ced6dbe78b87c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.38/supabase_3.6.0-beta.38_linux_arm64.tar.gz"
      sha256 "51009c80bb11f7c36959c4347a25981c1c572613c71f73d546b0780f9e2fa41f"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.38/supabase_3.6.0-beta.38_linux_amd64.tar.gz"
      sha256 "3912cc10a1175ce5771cbdf72d2795b5891ccb80ea88dd056a61a7bb2b2254c9"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
