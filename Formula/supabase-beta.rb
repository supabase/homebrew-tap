class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.14/supabase_3.6.0-beta.14_darwin_arm64.tar.gz"
      sha256 "a127e8a54d5e7de4787af67829b5ced073c1cf448430a8b8bde57a736088f8fd"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.14/supabase_3.6.0-beta.14_darwin_amd64.tar.gz"
      sha256 "aa6abb3ccfc647024def4a220d575ebe161f0079abbcc91d341ea78bf08a8705"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.14/supabase_3.6.0-beta.14_linux_arm64.tar.gz"
      sha256 "544a3d91c93520d197d6e9127526c2836aee00b1575fe8cb29da57d9b0dac040"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.14/supabase_3.6.0-beta.14_linux_amd64.tar.gz"
      sha256 "36fbf1bb3e5c4be2b66638942ac67754bd8ad05c15bd83008e280972c1872328"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
