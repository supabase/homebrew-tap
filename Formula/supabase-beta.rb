class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.15"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.15/supabase_3.5.0-beta.15_darwin_arm64.tar.gz"
      sha256 "43afd9905e1c0ca51fb699d28371640ae91dd0943b8d17319de9c51b3dab7624"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.15/supabase_3.5.0-beta.15_darwin_amd64.tar.gz"
      sha256 "a32b2518142dccac9a0ea40ef5fe2fc5c3793c534ff1c0cacbfd3896330a094d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.15/supabase_3.5.0-beta.15_linux_arm64.tar.gz"
      sha256 "dee3fa18d8a4ec6855edaf240ee5b4732c6359534dbc675f37083cfe3f4cea08"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.15/supabase_3.5.0-beta.15_linux_amd64.tar.gz"
      sha256 "427aee8e555496f8ded7a4834f44a4ce0b6d29f22d22c84540982cc6b63a6b75"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
