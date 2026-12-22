class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.23/supabase_3.8.0-beta.23_darwin_arm64.tar.gz"
      sha256 "63a4d7a6cc673c3c660ffd3d4c02fe41d519b6ba51824c2c9dc3e296fc68f32e"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.23/supabase_3.8.0-beta.23_darwin_amd64.tar.gz"
      sha256 "abe0a0a6fda213e3b7acca640747aaf1062be5aff2308f9529f23a96311d55aa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.23/supabase_3.8.0-beta.23_linux_arm64.tar.gz"
      sha256 "47d03b4c933cd9d7b498ff25eec5964e0776ab7f0ed3898033f8aed9d8ed7d8c"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.23/supabase_3.8.0-beta.23_linux_amd64.tar.gz"
      sha256 "8e439462c49c3c9e56e7fdbe3ab62c717147d3b62e2aea005464d9dd395379d6"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
