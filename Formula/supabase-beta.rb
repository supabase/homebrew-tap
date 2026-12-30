class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.9.0-beta.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.7/supabase_3.9.0-beta.7_darwin_arm64.tar.gz"
      sha256 "211a8c68c668c10be6f22742d948ec33fb3f207ca96d46f820b96c5db18bf49a"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.7/supabase_3.9.0-beta.7_darwin_amd64.tar.gz"
      sha256 "43f07bd3af9f7608cdf0c373d21c1bff61ecb24bebb077ff4c0d84528e7cfc4a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.7/supabase_3.9.0-beta.7_linux_arm64.tar.gz"
      sha256 "becb6aff299e8b32d5e6cd37d001e6a20a7c28845af29d8c561b5f66738dc431"
    else
      url "https://github.com/supabase/cli/releases/download/v3.9.0-beta.7/supabase_3.9.0-beta.7_linux_amd64.tar.gz"
      sha256 "3e2ac6a2d85388be048dfe161487edcf8f481a49d4d249a82e99f7b2c195dbfd"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
