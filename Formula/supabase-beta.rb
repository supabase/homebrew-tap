class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.3/supabase_3.6.0-beta.3_darwin_arm64.tar.gz"
      sha256 "eb00fe0b4bfa41ff51e5f3cf9a15699416cf290dfb3b3adb4be7569c694ac6ee"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.3/supabase_3.6.0-beta.3_darwin_amd64.tar.gz"
      sha256 "49578e89396f7e79ff502cdb9fc6832834a8564971e49e7e341c7f355c84ce1e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.3/supabase_3.6.0-beta.3_linux_arm64.tar.gz"
      sha256 "c6e85e7610cef7cf670689302f7c8e3f2e55db0158554fbcd1e4a9275322ab98"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.3/supabase_3.6.0-beta.3_linux_amd64.tar.gz"
      sha256 "07d408a278ab66edefe818f6e8afb2f300dda59bb30bea821001e3b2cbfbe9dd"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
