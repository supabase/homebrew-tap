class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.25"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.25/supabase_3.8.0-beta.25_darwin_arm64.tar.gz"
      sha256 "9114adfbedf71014b493d464b31501dbc8a552089e6c66715c411131d6f4a779"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.25/supabase_3.8.0-beta.25_darwin_amd64.tar.gz"
      sha256 "4abf96a6a353f5c6bc2f486d7313f8d5fc816a3e05bf647a4c4d6372a485d153"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.25/supabase_3.8.0-beta.25_linux_arm64.tar.gz"
      sha256 "5945d2891473226809587c18b746bdf8b54fdbf18a1674fdf3e0f30aee65e1be"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.25/supabase_3.8.0-beta.25_linux_amd64.tar.gz"
      sha256 "5620ff4d6caaf61bf5f7b05282f10a0e85296f3e2e7e245b1e1488343189ef34"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
