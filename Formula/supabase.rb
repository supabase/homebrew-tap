class Supabase < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0/supabase_3.5.0_darwin_arm64.tar.gz"
      sha256 "cb2a3640d496c20ad376b4a7bae709c228ef22d95bd6860c9c250f0dd35ba282"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0/supabase_3.5.0_darwin_amd64.tar.gz"
      sha256 "1239c00fdbaab557e09d439806494c71344e42d0c1cca2664d0e75d9d9a7881b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0/supabase_3.5.0_linux_arm64.tar.gz"
      sha256 "d2f9dff3c7f26f90f886df4ea5d9c3db49a9695a4df9a43c3582542c8c5187b8"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0/supabase_3.5.0_linux_amd64.tar.gz"
      sha256 "bde26c74b368a8f564e931fd2094c1549405ed62e047e42238eb8e38a9fa869c"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
