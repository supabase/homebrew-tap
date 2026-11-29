class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.7/supabase_3.5.0-beta.7_darwin_arm64.tar.gz"
      sha256 "f4f7293f7a80bea712120b2badcaf4e1be5cedcafd5f692c23331f589b484447"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.7/supabase_3.5.0-beta.7_darwin_amd64.tar.gz"
      sha256 "af99daf5e834b4221cf8aba41f0e3feeb78475b5fd37da82effc013668513e9d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.7/supabase_3.5.0-beta.7_linux_arm64.tar.gz"
      sha256 "c106a0d12840be97bc26dc88911afe0bb8585e00107caf2d5207149b4a1f13d8"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.7/supabase_3.5.0-beta.7_linux_amd64.tar.gz"
      sha256 "443eae3acd75a0669a137df9cc574dd103e19dc2b4eaf3e9d7083615fe697ee5"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
