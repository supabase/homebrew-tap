class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.25"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.25/supabase_3.6.0-beta.25_darwin_arm64.tar.gz"
      sha256 "5fbed3bf3b9baa5b0ae2263ff9cdcfd5d9a75f21cb11a33561363a20f24412ad"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.25/supabase_3.6.0-beta.25_darwin_amd64.tar.gz"
      sha256 "35e255a3dff122882af707c7565098369c91d56f03c23655b2dc8847a07fda98"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.25/supabase_3.6.0-beta.25_linux_arm64.tar.gz"
      sha256 "e76c3bed605726340892fd30383c04c8c2cfb34ce73345f522e3147042d46851"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.25/supabase_3.6.0-beta.25_linux_amd64.tar.gz"
      sha256 "2cd4430486c79f84b84a517be37941bb50310fb49eed136e12b51bdb75cabea2"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
