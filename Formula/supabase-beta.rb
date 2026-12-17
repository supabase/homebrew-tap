class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.30/supabase_3.7.0-beta.30_darwin_arm64.tar.gz"
      sha256 "e08db340c27663df6c01dfdfa4e66dca8bb2fcfce9217fea2466305d9422cc2d"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.30/supabase_3.7.0-beta.30_darwin_amd64.tar.gz"
      sha256 "2de9c41229b907ca642e01a3669c0ad51aabbbc86ea47fba853155dc3d98070e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.30/supabase_3.7.0-beta.30_linux_arm64.tar.gz"
      sha256 "ab38bbb3375cdc8e616f1ded3027564a623b2e11c3fc0297434692e3d2019e3b"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.30/supabase_3.7.0-beta.30_linux_amd64.tar.gz"
      sha256 "adf4401b401d1e11bfe74fa3cfb4a28871b48a8b6087f789c4f630a2492f141e"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
