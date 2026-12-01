class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.22"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.22/supabase_3.5.0-beta.22_darwin_arm64.tar.gz"
      sha256 "5a5b92a60e7a8a509256f3af6b3fbb04f12faffb2e1ce17f683c02196e9b8fc6"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.22/supabase_3.5.0-beta.22_darwin_amd64.tar.gz"
      sha256 "9bb116fe585a921e4317ac8df1a62c977a54dfa3526edf30c365e9561916373d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.22/supabase_3.5.0-beta.22_linux_arm64.tar.gz"
      sha256 "7fe1f3cf8bc9b6d63991de3ce42ca46b1891af2a8bb80c510bab4fa15bd8e57f"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.22/supabase_3.5.0-beta.22_linux_amd64.tar.gz"
      sha256 "cf64fa66f1c85f261a6d2ffbb576c2b8f28ca0b592cc9cb008630db1316fec0e"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
