class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.17/supabase_3.6.0-beta.17_darwin_arm64.tar.gz"
      sha256 "a255ef1bf67bda2e3f643d038c686cdd24a36fa5a8e43a845a66ed2719b79ba5"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.17/supabase_3.6.0-beta.17_darwin_amd64.tar.gz"
      sha256 "6cf6ce8e77ca17b8aa589630d6196069b89d8393b539aa5776f783edb7fc0aad"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.17/supabase_3.6.0-beta.17_linux_arm64.tar.gz"
      sha256 "73ed57604f5e3e9c6f957400bd23b13f59b93909a621d315df801fd09fb35dec"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.17/supabase_3.6.0-beta.17_linux_amd64.tar.gz"
      sha256 "84457a8ef26fe5b1c097cc5a1511dfa1126f228c9b61518a64c7b00628c6c6de"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
