class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.1-beta.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.1-beta.1/supabase_3.6.1-beta.1_darwin_arm64.tar.gz"
      sha256 "299f81aefd6d1ee9c0911c8dc174260b1f033bbdfde353cdaae35ddd233ae215"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.1-beta.1/supabase_3.6.1-beta.1_darwin_amd64.tar.gz"
      sha256 "ce7385929c180e9bfc2b73ed1ac83f4bf5b7d59ab31811f2e8d8c75578c86d91"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.1-beta.1/supabase_3.6.1-beta.1_linux_arm64.tar.gz"
      sha256 "76ceedd92d710faa06a2725baf1f4936eaba0ca386db48bbe2d9e13ec7bbe9b7"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.1-beta.1/supabase_3.6.1-beta.1_linux_amd64.tar.gz"
      sha256 "be8db851d1b5a590944fc58d575d180082d0ac6af957fed0958ca6c84ecf0b38"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
