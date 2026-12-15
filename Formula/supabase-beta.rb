class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.17/supabase_3.7.0-beta.17_darwin_arm64.tar.gz"
      sha256 "09fc24571c68aabc7ba4683739b726b6c6c12694488235f6930f5ad75c7ee4d7"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.17/supabase_3.7.0-beta.17_darwin_amd64.tar.gz"
      sha256 "40508830193d20725289e8f90c6b18435e99221f988051f4c2c707d7cb563772"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.17/supabase_3.7.0-beta.17_linux_arm64.tar.gz"
      sha256 "feeb2004615ea9c699b0cccb4e2a7fe9faead5e0c3ea49f40d7dde6f4e141c83"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.17/supabase_3.7.0-beta.17_linux_amd64.tar.gz"
      sha256 "55624692f6a450f813644c886dc50ac613d7577680fc3094bb5367bcedad4410"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
