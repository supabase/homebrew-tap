class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.20"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.20/supabase_3.8.0-beta.20_darwin_arm64.tar.gz"
      sha256 "661539e660daab24efe5a336cfb3360b3b6455c1c82cb54f51b467dba3693b90"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.20/supabase_3.8.0-beta.20_darwin_amd64.tar.gz"
      sha256 "00b9ff5269be921aa17ca3fec0d97b4ead1630b0106d96d691b56a8c44df3948"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.20/supabase_3.8.0-beta.20_linux_arm64.tar.gz"
      sha256 "f1f998e0662acf59106eaff5bb9d184451dc733f7612f4ebe4c9fad8ad435917"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.20/supabase_3.8.0-beta.20_linux_amd64.tar.gz"
      sha256 "cae7889539fa807edb8c78edf5711caa61af28f0f34f34a2d2a37cbb41fc5df4"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
