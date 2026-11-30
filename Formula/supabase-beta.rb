class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.10/supabase_3.5.0-beta.10_darwin_arm64.tar.gz"
      sha256 "1051e3ce7dedd61d1dbf5d6d153d17c3251764711d0cc89e1538855e440bdaad"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.10/supabase_3.5.0-beta.10_darwin_amd64.tar.gz"
      sha256 "7c611eee8e093937214896c4371aba6c6c037f7e915240b475978ce25e605110"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.10/supabase_3.5.0-beta.10_linux_arm64.tar.gz"
      sha256 "b1dc8cd3e30029f07f946e2254d2754b6917881bc825fb7e6fdbd874dcff194f"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.10/supabase_3.5.0-beta.10_linux_amd64.tar.gz"
      sha256 "c6b6db9cc41ce821ccf78a1a31c4d7862060d28883ddfd6c27a545a1df4855d4"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
