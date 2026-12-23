class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.9.0-beta.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.1/supabase_3.9.0-beta.1_darwin_arm64.tar.gz"
      sha256 "69cb79b33db67a9ba701072c684195f4e4fe04b64fb72750914a39a8ae8f3dd5"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.1/supabase_3.9.0-beta.1_darwin_amd64.tar.gz"
      sha256 "06303a448a14fa30e5c7c4adcaf427d5f92495e74b83941ad9503bf46e2691e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.1/supabase_3.9.0-beta.1_linux_arm64.tar.gz"
      sha256 "fb448fdf20edcdab2bff2faaa1d3dd2e8e33aa072a20d8a76ca2c109a313f03e"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.1/supabase_3.9.0-beta.1_linux_amd64.tar.gz"
      sha256 "b2dae647e9173d6002bb5fa25efcd8630e6097d4f836d9fb81e772247284ac85"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
