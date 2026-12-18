class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.9/supabase_3.8.0-beta.9_darwin_arm64.tar.gz"
      sha256 "2acbbf504877000ad612867fd753f7a3467f29e121cb8bcee70dbf9bfe34aba8"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.9/supabase_3.8.0-beta.9_darwin_amd64.tar.gz"
      sha256 "9a7144a39756e35ccbe8762c91d708565908348bfd71aff092726d11855e569c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.9/supabase_3.8.0-beta.9_linux_arm64.tar.gz"
      sha256 "39bdc762bee9d1c8872628e2925177c3a978bdebfd862f6195a8914895813197"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.9/supabase_3.8.0-beta.9_linux_amd64.tar.gz"
      sha256 "b24e581039ba9bf7e90d19d561fdaf060ca9dec2aaf8e7419b6d8cb570454304"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
