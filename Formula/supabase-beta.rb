class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.4/supabase_3.6.0-beta.4_darwin_arm64.tar.gz"
      sha256 "e88c8050d1f868a675b73e2a5b7c523cf40013f133b8aef33b0ab34581cb0753"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.4/supabase_3.6.0-beta.4_darwin_amd64.tar.gz"
      sha256 "e1176003698e5d35adacf06c7ac6aa916966c441e2fd99425416b0d0ce3a746a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.4/supabase_3.6.0-beta.4_linux_arm64.tar.gz"
      sha256 "9e4a85e2e2a98e9610eb7fca59074d1b3d267f356417c309e00182fc3c882bcd"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.4/supabase_3.6.0-beta.4_linux_amd64.tar.gz"
      sha256 "6f89ae5338ab6b0d9f14451f3b5d71583223143f0660a8cf395c5fc379836c52"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
