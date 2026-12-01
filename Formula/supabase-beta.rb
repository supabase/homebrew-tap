class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.19/supabase_3.5.0-beta.19_darwin_arm64.tar.gz"
      sha256 "e8d375979026e82c8bf8e210ebba51931c321116d6da1963ed033a549f454776"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.19/supabase_3.5.0-beta.19_darwin_amd64.tar.gz"
      sha256 "53171983e935c975fe9d45df013b9683f337e6eb57a01d94fa3cc17a523ef70c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.19/supabase_3.5.0-beta.19_linux_arm64.tar.gz"
      sha256 "aad6366965106a23db8b58259d476e92c56626b2e31768ccc6481345fef403b2"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.19/supabase_3.5.0-beta.19_linux_amd64.tar.gz"
      sha256 "3e58f590d4f514b49be6a7ce06f7563f0b757ae408c49dda854b4f38670ff37b"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
