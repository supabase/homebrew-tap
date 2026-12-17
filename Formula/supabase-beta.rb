class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.2/supabase_3.8.0-beta.2_darwin_arm64.tar.gz"
      sha256 "a73c1161056eb19df2e8dd9091aa4b05bc5ed1d79d945071c944ad793cdf0af2"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.2/supabase_3.8.0-beta.2_darwin_amd64.tar.gz"
      sha256 "34592a59e124330c6acb09e8cd9ff82ee838de10b1aa5bd285eddde7f27278c7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.2/supabase_3.8.0-beta.2_linux_arm64.tar.gz"
      sha256 "b88e64b1a078ad92b43b84e7d2e96868634f2971e7692175b4c97833fa1af407"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.2/supabase_3.8.0-beta.2_linux_amd64.tar.gz"
      sha256 "4fb1a8d3296fbb1366ec4f8c2708f945fb89565af04ba5a40342ccf535315bfa"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
