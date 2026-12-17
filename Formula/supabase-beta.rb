class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.1-beta.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.1-beta.1/supabase_3.7.1-beta.1_darwin_arm64.tar.gz"
      sha256 "e85e0f9e0bc70cbe3326697d1071f46498afaa8dabd22922f2c961f2e201e41c"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.1-beta.1/supabase_3.7.1-beta.1_darwin_amd64.tar.gz"
      sha256 "00a2e27bc93d497825f5288959217288848bb6f827c588abda7f453992400ae6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.1-beta.1/supabase_3.7.1-beta.1_linux_arm64.tar.gz"
      sha256 "7e6c6d30dd1d22b662f2f55ad26d6d75938cf8c65868659c533634d6552ce4fe"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.1-beta.1/supabase_3.7.1-beta.1_linux_amd64.tar.gz"
      sha256 "b229afeb97d4fbda47d305099b84db8c93087e24df5ebf6cf7e217a4b459b7df"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
