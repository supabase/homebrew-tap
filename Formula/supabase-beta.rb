class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.13"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.13/supabase_3.8.0-beta.13_darwin_arm64.tar.gz"
      sha256 "c49a72728770342b15a0745c6939c76a1c50f1467bd19654989138eff818986d"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.13/supabase_3.8.0-beta.13_darwin_amd64.tar.gz"
      sha256 "720f16090db7dfae4f2ca880bc9c6d8256351f0be7f678f2f68d75a0178af540"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.13/supabase_3.8.0-beta.13_linux_arm64.tar.gz"
      sha256 "c9836f059eaac42925d563e8a254ec3c168060e170700d1bf809aee9c0ae24c8"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.13/supabase_3.8.0-beta.13_linux_amd64.tar.gz"
      sha256 "9f8f76b9de271799c657805d596609dc1b45959141c4c76d28f70351d1e13e56"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
