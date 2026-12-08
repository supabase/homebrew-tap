class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.32"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.32/supabase_3.6.0-beta.32_darwin_arm64.tar.gz"
      sha256 "b0a3336e113259eea07095e48c709501399681319e648bce674db7c2261f199b"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.32/supabase_3.6.0-beta.32_darwin_amd64.tar.gz"
      sha256 "aaa5f0c6a5a36186cc7f90935ac7f32aafb6daeaa7a292e9f000c9a32ad3d80c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.32/supabase_3.6.0-beta.32_linux_arm64.tar.gz"
      sha256 "fcfb90a0a65fcb2e439053c980ab64d23b710c8cde347122f241520be82f5751"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.32/supabase_3.6.0-beta.32_linux_amd64.tar.gz"
      sha256 "8186991e9b3679d87b652d923725e2513258503cfdcc806c3ddc33d448e1f57b"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
