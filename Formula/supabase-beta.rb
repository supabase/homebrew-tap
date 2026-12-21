class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.14/supabase_3.8.0-beta.14_darwin_arm64.tar.gz"
      sha256 "8bd15f5ac1a26efff77de27712d7af406bf8c1fc655e09c1fb61b289c318b6f0"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.14/supabase_3.8.0-beta.14_darwin_amd64.tar.gz"
      sha256 "0389f50c477b1e2bcb831a4069e27b83d0ae2e550738d9f520732521df3c73ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.14/supabase_3.8.0-beta.14_linux_arm64.tar.gz"
      sha256 "4f4aacade46380ae8dddefbc275d54f507be60a5a881e10d1c220708c31796b3"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.14/supabase_3.8.0-beta.14_linux_amd64.tar.gz"
      sha256 "c2d2f19aaf61c71421f4efc8cdefe6a155d4ea88c2f207b19a5245fc95585153"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
