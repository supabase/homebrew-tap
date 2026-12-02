class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.6/supabase_3.6.0-beta.6_darwin_arm64.tar.gz"
      sha256 "0609307a106401758962cd9f0b2759792b3d1199f663fa8d23d07dda8fbca3f8"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.6/supabase_3.6.0-beta.6_darwin_amd64.tar.gz"
      sha256 "cc43643da5fc53d68b2bff7298728ebd0c61e1ef0ed5e3496b4cf0ba6609d386"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.6/supabase_3.6.0-beta.6_linux_arm64.tar.gz"
      sha256 "f9482cef9c6fc670f8b73dc38299eb0b7b3401e127f39964bc84044fa6111530"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.6/supabase_3.6.0-beta.6_linux_amd64.tar.gz"
      sha256 "0f2270a3e81fb5a8eed3388399d8b7e4fe87d9c4d222ef945043b92c915c4102"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
