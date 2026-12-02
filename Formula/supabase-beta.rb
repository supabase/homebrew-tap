class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.8/supabase_3.6.0-beta.8_darwin_arm64.tar.gz"
      sha256 "80ae2869f7bfca37ffccccea3747215bf3bf085d534387fc87391e0f5a2f335a"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.8/supabase_3.6.0-beta.8_darwin_amd64.tar.gz"
      sha256 "34a46f41fdc9feba5bbaa7bb0d9c967f8ebfa86720986107e28cb4fdcf8bc788"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.8/supabase_3.6.0-beta.8_linux_arm64.tar.gz"
      sha256 "89c66041942e2b9f848a2aeef102e9b21397e7b81e537ce1f6d60c6d01a19e25"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.8/supabase_3.6.0-beta.8_linux_amd64.tar.gz"
      sha256 "e4377bcd3c3ddbe6f4ccf33c2a96c36b14bc487ec0e49f2f318e03ef964bcbd6"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
