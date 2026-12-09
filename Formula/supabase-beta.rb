class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.37"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.37/supabase_3.6.0-beta.37_darwin_arm64.tar.gz"
      sha256 "c799b2770e71dbd097abea6252e60907c3111151ab3ec26782d5c5e2adf89d82"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.37/supabase_3.6.0-beta.37_darwin_amd64.tar.gz"
      sha256 "2c0e81ddd50818b985e959e031a4e4390797a64472908021f7472c3ba2892528"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.37/supabase_3.6.0-beta.37_linux_arm64.tar.gz"
      sha256 "94ff9d5aab32b9c029e7b1d842bfdcaab02ef40d9b8233a2306a2f53952b7cc3"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.37/supabase_3.6.0-beta.37_linux_amd64.tar.gz"
      sha256 "8e0aeb5280ba086282bb957b325e588e7378ecdae65b2265cca0c4f75d3889f2"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
