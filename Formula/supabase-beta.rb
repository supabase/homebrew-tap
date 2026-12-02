class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.5/supabase_3.6.0-beta.5_darwin_arm64.tar.gz"
      sha256 "1f9becca8cfb12f7bc56d36df4de0010a15506479f6b8470c7d5c6b03dccc640"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.5/supabase_3.6.0-beta.5_darwin_amd64.tar.gz"
      sha256 "ad78ecc7b8a2280e7b62eaf00856c52abfd64b5caa9e14f47deedbb8fbe72a2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.5/supabase_3.6.0-beta.5_linux_arm64.tar.gz"
      sha256 "ad47c852f59416095bc5a7ae0319fdea68f8ec112885459d18e6e1c005d417e2"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.5/supabase_3.6.0-beta.5_linux_amd64.tar.gz"
      sha256 "d03d74d986da8575633d5898836a2094c213ca16795b21ad5360fc4118843420"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
