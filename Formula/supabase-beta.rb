class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.2/supabase_3.7.0-beta.2_darwin_arm64.tar.gz"
      sha256 "20115fd7a8af2215e34a3f5fcba5402e923f078b234f9eed7a3070dea9436af9"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.2/supabase_3.7.0-beta.2_darwin_amd64.tar.gz"
      sha256 "ceee06573911f91957105f2b49ad16aee0940e54da43d1a840c236f6240fe143"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.2/supabase_3.7.0-beta.2_linux_arm64.tar.gz"
      sha256 "0f6bcebd45510ca03a9c1449e9a33810657b2bfb967f7390a8b18fa60ce74798"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.2/supabase_3.7.0-beta.2_linux_amd64.tar.gz"
      sha256 "91611c12826b9792b8a4f9fc6e9c38252169d18fde733b65d6eb19375908197e"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
