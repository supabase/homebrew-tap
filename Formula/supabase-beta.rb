class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.39"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.39/supabase_3.6.0-beta.39_darwin_arm64.tar.gz"
      sha256 "7856688580e9b5acffdb15022b156ffd421d03d62870f3eb0bedc5ab16518902"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.39/supabase_3.6.0-beta.39_darwin_amd64.tar.gz"
      sha256 "c6f8f0adb44621699acd8b00f8f2772363f034249f431c2f064459041c8f5993"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.39/supabase_3.6.0-beta.39_linux_arm64.tar.gz"
      sha256 "11d180f369b0b2f59995d271bcd74da07f2dd0b80925d4e6467a9237ec395a07"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.39/supabase_3.6.0-beta.39_linux_amd64.tar.gz"
      sha256 "f7b49d1b132c02573ff8004467cfc3cad04517a47bf1062bcb93abcabd83f523"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
