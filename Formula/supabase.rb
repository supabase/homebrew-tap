class Supabase < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0/supabase_3.8.0_darwin_arm64.tar.gz"
      sha256 "47258dedf2e2d59ad8ae4ba6854fd841362b8d942c41289a88998aeb431d0d79"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0/supabase_3.8.0_darwin_amd64.tar.gz"
      sha256 "6cb87c24ab871703afc77b49cf99bfbe57d46cc7d4ae975b0d5141157bf35e1c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0/supabase_3.8.0_linux_arm64.tar.gz"
      sha256 "d2486d8b98861b051b54a68f6e8dfa79248d30eb3cf4902f6e980749324abe90"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0/supabase_3.8.0_linux_amd64.tar.gz"
      sha256 "2400039a779e802bd6b347e153162b6bc22e9961d160e3fabe14d032a9dffc96"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
