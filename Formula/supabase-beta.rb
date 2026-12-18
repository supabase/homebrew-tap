class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.7/supabase_3.8.0-beta.7_darwin_arm64.tar.gz"
      sha256 "b9304f79ece82e7d1c96cd5ad06d29d1abac1a879a68f3cdfbbb0ea81fcc2dba"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.7/supabase_3.8.0-beta.7_darwin_amd64.tar.gz"
      sha256 "f0004bbaddb4ebeb681096d66fbf65644861c2bce4d4836a5cf83fd3b42d1901"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.7/supabase_3.8.0-beta.7_linux_arm64.tar.gz"
      sha256 "75af7a65c601991669a305d4a55a137aa8bdf42cb87fae786e659caf2eb5ab48"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.7/supabase_3.8.0-beta.7_linux_amd64.tar.gz"
      sha256 "36acc9867224ebc95336dcb30eba5c56b8a2ebea333e097aec7dae0e7faf94e2"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
