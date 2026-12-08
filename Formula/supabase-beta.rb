class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.31"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.31/supabase_3.6.0-beta.31_darwin_arm64.tar.gz"
      sha256 "5a70206791dc2a38ab19f07a40c1cf0413ec2818f322b025588a7f12c6ab4502"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.31/supabase_3.6.0-beta.31_darwin_amd64.tar.gz"
      sha256 "35200e93aae09f67ad7739c9184bb61abbd1f8174a1593f3299bb672431847a6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.31/supabase_3.6.0-beta.31_linux_arm64.tar.gz"
      sha256 "53e2cafcf4e2cbe39b6a24143833b19429fc65cd567f06d4801ba5b6433f9449"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.31/supabase_3.6.0-beta.31_linux_amd64.tar.gz"
      sha256 "79fdaef0cfb57d356d45c7cf3a8b5f41e01c7225d55a0feed359f6a8fa4006b1"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
