class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.3/supabase_3.7.0-beta.3_darwin_arm64.tar.gz"
      sha256 "c49c6fd802811b68ad6ecb7657f38c3d8b2f269ce108ca2140d1de5d9167bb81"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.3/supabase_3.7.0-beta.3_darwin_amd64.tar.gz"
      sha256 "577bd5ec0d63f186e130c8f4c9cc5502111a109bcdc11f3744e7ee32af18539c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.3/supabase_3.7.0-beta.3_linux_arm64.tar.gz"
      sha256 "0a83fbfbc1bb9f58548166960d9e0bd45aee57a710872286eec7a915ccf2701c"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.3/supabase_3.7.0-beta.3_linux_amd64.tar.gz"
      sha256 "0288612288f4df11298b41d4341ad618220a75d20efc3deecd49e691e9f9ccb7"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
