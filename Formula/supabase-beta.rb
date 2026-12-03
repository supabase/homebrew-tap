class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.9/supabase_3.6.0-beta.9_darwin_arm64.tar.gz"
      sha256 "6bad37045bc2454a7afec720d16906689d7548b0faf38a2ce4fed2db799bcec6"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.9/supabase_3.6.0-beta.9_darwin_amd64.tar.gz"
      sha256 "145803c709fe3754401743e1be672f033abe67e631b8cc29a425f3bfdd940a5c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.9/supabase_3.6.0-beta.9_linux_arm64.tar.gz"
      sha256 "2a4487a77d02434f055890bcc32ceaa6da56b7dda0082a2412f8ce403af94611"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.9/supabase_3.6.0-beta.9_linux_amd64.tar.gz"
      sha256 "040d9501321305518d6bdbb71ba4081e1d2b1ed24e7b7410e7c7715ec56ae5cf"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
