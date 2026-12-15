class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.18/supabase_3.7.0-beta.18_darwin_arm64.tar.gz"
      sha256 "1c0695845a68760532e7685590257f67558b66e647bad2d097811229800fc288"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.18/supabase_3.7.0-beta.18_darwin_amd64.tar.gz"
      sha256 "43ba33f1c732dd516c759a0db28b350695f8e886e7444f1ea0e30dfc85c6ce34"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.18/supabase_3.7.0-beta.18_linux_arm64.tar.gz"
      sha256 "a359db4ad14f6b1c2940eb458eb486abf1ac9b22e76009cdc0f990f69f8673dc"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.18/supabase_3.7.0-beta.18_linux_amd64.tar.gz"
      sha256 "25a16446ee235b8370ce837d671215abb60357f35ff3eb82dbf952fb0c127c95"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
