class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.40"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.40/supabase_3.6.0-beta.40_darwin_arm64.tar.gz"
      sha256 "f0356b4d58a395eab78d29bfc9d9cb21e0e61f899fd455dc8fb5248a7b61cfd2"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.40/supabase_3.6.0-beta.40_darwin_amd64.tar.gz"
      sha256 "68bc368479cecc4e477bccc1cde3bbe60c7cf0448ecb30f6efa5743390f725a7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.40/supabase_3.6.0-beta.40_linux_arm64.tar.gz"
      sha256 "9307b0fc70a4f1c5cd7d36e7d39b7ab1db6a2f09e0d9283acbb4da35090c4fe2"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.40/supabase_3.6.0-beta.40_linux_amd64.tar.gz"
      sha256 "55eaa9066a0b11dd23850170178133eb3236fc83569445be27badc9c4107b2fd"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
