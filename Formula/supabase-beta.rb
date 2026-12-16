class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.28"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.28/supabase_3.7.0-beta.28_darwin_arm64.tar.gz"
      sha256 "241d6d127afaec30ab13e7c5a36f620aabfa6ca470d6041031e811d69d785e72"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.28/supabase_3.7.0-beta.28_darwin_amd64.tar.gz"
      sha256 "4c43ce981d24998fd70a0ed65f1b1963ae95febad420c68280fdae4f3a1b1b60"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.28/supabase_3.7.0-beta.28_linux_arm64.tar.gz"
      sha256 "1b86f51af2b2002873987745655aba85f4489cb080c85dee5e6d2578f649e676"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.28/supabase_3.7.0-beta.28_linux_amd64.tar.gz"
      sha256 "0cefea6554babf0dd1b4c616cf3c6b87f929789e6bede9cb365d9dc8a7591072"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
