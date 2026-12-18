class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.8/supabase_3.8.0-beta.8_darwin_arm64.tar.gz"
      sha256 "f71c4c87d61396d2f562c3dc4db0b74031f3dfc85ea60c48fd48d45cd5e60f49"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.8/supabase_3.8.0-beta.8_darwin_amd64.tar.gz"
      sha256 "77c7c780db620736c97a354f50ac2f05a13edd572ea68d74fbb97b34e686f153"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.8/supabase_3.8.0-beta.8_linux_arm64.tar.gz"
      sha256 "2e38933b8f5a18cdfb4235d9f53abd5100372dba8cad37cfa5088aea1fa22bf5"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.8/supabase_3.8.0-beta.8_linux_amd64.tar.gz"
      sha256 "0132e92799ad448f98e56820a6188b0bb65a64c99b7785bfcd4c3926057c2976"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
