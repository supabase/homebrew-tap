class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.6/supabase_3.8.0-beta.6_darwin_arm64.tar.gz"
      sha256 "f52dc3a64b203f4359e8ebea2563e4cb30e4bf5cabb93cf0b5f5a456ba7d1cb8"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.6/supabase_3.8.0-beta.6_darwin_amd64.tar.gz"
      sha256 "60a38355c6fc0e76d27166896b3730f0b3c0206512fe1e836471afee1b48ed36"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.6/supabase_3.8.0-beta.6_linux_arm64.tar.gz"
      sha256 "baf7a05f396c9533516d98d85578bd9b4e40ba6f46066223e9078b7ca205bae1"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.6/supabase_3.8.0-beta.6_linux_amd64.tar.gz"
      sha256 "bd9644bfc8a4dc895b287d0c910d41811624c80eef287f566d109c73dba7b646"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
