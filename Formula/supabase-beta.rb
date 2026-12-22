class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.24"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.24/supabase_3.8.0-beta.24_darwin_arm64.tar.gz"
      sha256 "afc8ea9d454a790b6b575d9a34bbec0ab1d236016d2094f4d9c3d9d93da50b19"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.24/supabase_3.8.0-beta.24_darwin_amd64.tar.gz"
      sha256 "5b0fe347175de755c160e2eb1eea82592de98bb7c3e736de8b1795037fb59d45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.24/supabase_3.8.0-beta.24_linux_arm64.tar.gz"
      sha256 "7ace4788434d3d0ca55bdd3c8f960511fd6dbd4586703f658f164446fddb9afa"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.24/supabase_3.8.0-beta.24_linux_amd64.tar.gz"
      sha256 "1098db8761756918bf6e1e1f92c51001b1ad424e00ed4730ae60351e245acf5f"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
