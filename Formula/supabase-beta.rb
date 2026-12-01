class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.20/supabase_3.5.0-beta.20_darwin_arm64.tar.gz"
      sha256 "7194ea144018f0cbd93054776211626be17a755164275089a552a3fd7f39b216"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.20/supabase_3.5.0-beta.20_darwin_amd64.tar.gz"
      sha256 "05c33483b5af16b7d106d1288d3d34524404c02345f6bc35e32bbb167a739601"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.20/supabase_3.5.0-beta.20_linux_arm64.tar.gz"
      sha256 "f6d54751d2d5babb171ce92e4d360e718dc50a199a0488ec0feade0aaf37434f"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.20/supabase_3.5.0-beta.20_linux_amd64.tar.gz"
      sha256 "408b7edd894d4a9473ce400dffb6d06d773c0f1982082371a30cea9dea08aa53"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
