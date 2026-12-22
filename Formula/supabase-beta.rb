class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.17/supabase_3.8.0-beta.17_darwin_arm64.tar.gz"
      sha256 "bc98e1f61643fc9dc27ef4f765e99906d495ad4c5d029027c8aa7df248b4a4ec"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.17/supabase_3.8.0-beta.17_darwin_amd64.tar.gz"
      sha256 "222431d92609d867703ffc4642c0e8acef9894464b34a62d2b907e4f6fd48ed8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.17/supabase_3.8.0-beta.17_linux_arm64.tar.gz"
      sha256 "85191b9a4971767a48ebde5498e9c96ad614ea7f0a96c9e22aa78c94c737045a"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.17/supabase_3.8.0-beta.17_linux_amd64.tar.gz"
      sha256 "3979e36ac960b2ea868ded78a3c0ecefc972e03763d457238aa5086c1d2ae9b9"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
