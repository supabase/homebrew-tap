class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.11/supabase_3.7.0-beta.11_darwin_arm64.tar.gz"
      sha256 "2d53c3642219f0fd4e7f59e76b5d3e6906999892a377e5af16c06100939c788f"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.11/supabase_3.7.0-beta.11_darwin_amd64.tar.gz"
      sha256 "0b5b45bd101812ad5c1d3e9528f3009bdf521546c073c5bd6061ddb5082a9bd9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.11/supabase_3.7.0-beta.11_linux_arm64.tar.gz"
      sha256 "4bc88147464d5c40678ce647cbbba3c01fa901869c3c5946ac90b4b41010c3fb"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.11/supabase_3.7.0-beta.11_linux_amd64.tar.gz"
      sha256 "d1eb72641bdabd4172447278cffccf1c2546537e4158276f729e4976d8199096"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
