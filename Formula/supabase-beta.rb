class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.9.0-beta.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.10/supabase_3.9.0-beta.10_darwin_arm64.tar.gz"
      sha256 "0a3c43849de048c6cbecdd36a9a53f9bf76c378e4dd517d7fe50680f03c625e6"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.10/supabase_3.9.0-beta.10_darwin_amd64.tar.gz"
      sha256 "4401321ec0b4e51bd56f3b6b338e751d904c51d4fa7e42651c7539246728e950"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.10/supabase_3.9.0-beta.10_linux_arm64.tar.gz"
      sha256 "ebf9f855792bb6e263962181c2a62e101d266c0ba72d2512e319232ada3eda9c"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.10/supabase_3.9.0-beta.10_linux_amd64.tar.gz"
      sha256 "c89c78a19302a94df3ea5f41b04b3a52c588a58e6125a89d105273e323c92fe0"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
