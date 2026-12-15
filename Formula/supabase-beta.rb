class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.16"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.16/supabase_3.7.0-beta.16_darwin_arm64.tar.gz"
      sha256 "f737ad98b679f90588f5842d17975a0d327ea6d6dc071a191c6c979f08747ceb"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.16/supabase_3.7.0-beta.16_darwin_amd64.tar.gz"
      sha256 "7c5592037ea730b2a4a626fe2dc372d8d5d4a24ac4d34b25297ef8ba10bfe925"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.16/supabase_3.7.0-beta.16_linux_arm64.tar.gz"
      sha256 "b6271ae9b7cf82c5669183537a4bbca482253cca7b56aff90869d940bec18359"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.16/supabase_3.7.0-beta.16_linux_amd64.tar.gz"
      sha256 "2845d56885df25bd454b270922d7064ed9f7c79a676b8b75a9750aa7293348fe"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
