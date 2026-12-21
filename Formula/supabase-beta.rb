class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.16/supabase_3.8.0-beta.16_darwin_arm64.tar.gz"
      sha256 "d254a4cbb867765d87aef2900bb3a78c775a5f593520e6d80b9740e4828304ba"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.16/supabase_3.8.0-beta.16_darwin_amd64.tar.gz"
      sha256 "ca3a8a327ce1b4bd7999e67e15d77b11012b2cc310261d9d88b884c5bb9a800b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.16/supabase_3.8.0-beta.16_linux_arm64.tar.gz"
      sha256 "bd1479b3594f7262de6340a1834de642ca8284fcc8bd5ac320222ad763fa1976"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.16/supabase_3.8.0-beta.16_linux_amd64.tar.gz"
      sha256 "d198ffc3f881a85775d4db65ad4b3e413375347ac165b1e1d348cbe65fd3fd31"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
