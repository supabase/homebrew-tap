class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.16/supabase_3.5.0-beta.16_darwin_arm64.tar.gz"
      sha256 "2e9a58d631d7f9d73071b7f587f1d7ac33e29fd880d79444084b085bea9be888"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.16/supabase_3.5.0-beta.16_darwin_amd64.tar.gz"
      sha256 "8a14132da1b3c7ed190fba045689d79a5bad362bd78aa72a5f8fca0a8cb1a55a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.16/supabase_3.5.0-beta.16_linux_arm64.tar.gz"
      sha256 "93862395ac6c39ef14a5c96f2dd75071b2ab1ffd4efb77ffe6106dbc7f8209c5"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.16/supabase_3.5.0-beta.16_linux_amd64.tar.gz"
      sha256 "b948890459d420c410c7b758eff0fdb6e956f8457f94b61b64a2974543dd6c53"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
