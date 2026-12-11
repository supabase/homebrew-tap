class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.1/supabase_3.7.0-beta.1_darwin_arm64.tar.gz"
      sha256 "9c63f5dc3e2ee9c27aaf828324c05940d8e9b1c22a1e02ae458290f5c11ab9b1"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.1/supabase_3.7.0-beta.1_darwin_amd64.tar.gz"
      sha256 "8f688a463c4a8f7b32191537dfec6c0960ab835b3bd4c43ef336db60b56fbcd3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.1/supabase_3.7.0-beta.1_linux_arm64.tar.gz"
      sha256 "aa9f9d1ab9afb35b2a5b539be42c07312d0a4dd8e07bf76ac4f738a76fdc23c7"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.1/supabase_3.7.0-beta.1_linux_amd64.tar.gz"
      sha256 "f3b11ecc6b256d57a43821c9c8f74029fa6908b0ca172a92397c06fbed8681be"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
