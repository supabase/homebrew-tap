class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.12/supabase_3.8.0-beta.12_darwin_arm64.tar.gz"
      sha256 "c671eb3c475a65d38277ddd8f0e24344f3320abd3d8dfd1ac1f16b7823d8bb8a"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.12/supabase_3.8.0-beta.12_darwin_amd64.tar.gz"
      sha256 "a035d0fcabe80c88f71f73afe13ff376b2f2ab9aed5b5f929a5a1157d56e1131"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.12/supabase_3.8.0-beta.12_linux_arm64.tar.gz"
      sha256 "72a06e446e8a5016d52507e6ca8416fa765df816dc73fa89edb02b4f34efb2fe"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.12/supabase_3.8.0-beta.12_linux_amd64.tar.gz"
      sha256 "58e225c332c58a98aed392ac6d3ced90faf0618254437b98d8b776a25f1b0ee5"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
