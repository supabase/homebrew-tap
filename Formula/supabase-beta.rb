class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.14/supabase_3.7.0-beta.14_darwin_arm64.tar.gz"
      sha256 "7ad890aa8b62e3bd45cd8a569a485669ab29bf5c3a971cea4da8479a4592243b"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.14/supabase_3.7.0-beta.14_darwin_amd64.tar.gz"
      sha256 "81d9827f38fb37341e3b7d4eb2519327f0a9df36d9be73245661c20ba8f00c0b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.14/supabase_3.7.0-beta.14_linux_arm64.tar.gz"
      sha256 "bba84655be4e7501e024f63ccf067df319f4969d42b95231888553cc1e89c763"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.14/supabase_3.7.0-beta.14_linux_amd64.tar.gz"
      sha256 "4da32a2eeb6e01df4254054b3c6c87174cd7dca5e888d21443d2d1c3e87c1812"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
