class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.9.0-beta.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.6/supabase_3.9.0-beta.6_darwin_arm64.tar.gz"
      sha256 "977be514c2a88b9e6131d5596a068431cbc4c8da0e7096846b003896080e8d3c"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.6/supabase_3.9.0-beta.6_darwin_amd64.tar.gz"
      sha256 "e6b8a640655f2fe9e58aefa2f7d298163224073d2ac88d2a9e4ec1e171a70be0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.6/supabase_3.9.0-beta.6_linux_arm64.tar.gz"
      sha256 "4910e9c707964ae37dcfd8bc60e345a1005a2a8ffd02af843689f9d2baa758a3"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.6/supabase_3.9.0-beta.6_linux_amd64.tar.gz"
      sha256 "d0228e126b6741a83ce30783d768560534a8096b62d839ee3c817ca258bc3cd5"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
