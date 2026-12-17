class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.29/supabase_3.7.0-beta.29_darwin_arm64.tar.gz"
      sha256 "efceba414eada7d05552423bed4b6333be333bd138e2423e40afa40694ca9e42"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.29/supabase_3.7.0-beta.29_darwin_amd64.tar.gz"
      sha256 "b1dceb2aab7204f8ef26257edf68fa5325ef72dfcb5cfa438489ae3fcb71af83"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.29/supabase_3.7.0-beta.29_linux_arm64.tar.gz"
      sha256 "0e905009f2d2a57237aae44557551bfe90bec4d6063f726cbe697a997e70c4b5"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.29/supabase_3.7.0-beta.29_linux_amd64.tar.gz"
      sha256 "aa70015da9878948d2bd868d06850d6b7922f17525e23363ccb70bad03112176"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
