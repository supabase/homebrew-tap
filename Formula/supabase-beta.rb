class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.1/supabase_3.8.0-beta.1_darwin_arm64.tar.gz"
      sha256 "38946946cb29173762659b96ed45948c9c292ba217143e4a9c553d3b34a31dce"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.1/supabase_3.8.0-beta.1_darwin_amd64.tar.gz"
      sha256 "70c775d4e6898434e8025ab6db51e0b78823cbc920a9a9259fb088c9b5675fb9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.1/supabase_3.8.0-beta.1_linux_arm64.tar.gz"
      sha256 "7c0673765907a9ed0e08e8ea0aaa11ae2cfd5bb9f0975ab4d5610f4d0b50c927"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.1/supabase_3.8.0-beta.1_linux_amd64.tar.gz"
      sha256 "825078df5dd2c4df939e63bd7d32c1a14ee61c87c7d9bf2a9e1fb7e02a310b8a"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
