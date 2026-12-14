class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.5/supabase_3.7.0-beta.5_darwin_arm64.tar.gz"
      sha256 "e0403c284d712027d8dc2d35458f88e2bc634fb52011fa285726d6d673402c1b"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.5/supabase_3.7.0-beta.5_darwin_amd64.tar.gz"
      sha256 "78f1f0c16ef159aa755dca8febb8720d8da5f0627b052010567bf3a79e3e3e58"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.5/supabase_3.7.0-beta.5_linux_arm64.tar.gz"
      sha256 "404d436308fe10c773467f5305d936e234827ea8f1e1ed3f1c051c94e42f62e5"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.5/supabase_3.7.0-beta.5_linux_amd64.tar.gz"
      sha256 "27c5e4ff2e52ae49f7492700ced0b0264f79055616df21f91141f02d2580f960"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
