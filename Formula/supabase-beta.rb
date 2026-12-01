class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.21"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.21/supabase_3.5.0-beta.21_darwin_arm64.tar.gz"
      sha256 "08c1621e845049def4df5d914e747dadc575f1c95514053a24915cda596ff343"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.21/supabase_3.5.0-beta.21_darwin_amd64.tar.gz"
      sha256 "b05577082c8570a3584880e04e5c8ea4ba249765710db267024be3a467467a19"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.21/supabase_3.5.0-beta.21_linux_arm64.tar.gz"
      sha256 "79aeacfba55a99ccea4c375751d5848decda81f8523dbb02cac25d4d86f8d16a"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.21/supabase_3.5.0-beta.21_linux_amd64.tar.gz"
      sha256 "070120288a398e26eb8078f84fbf4c00607ac341250f7a6677ef792d9434de6a"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
