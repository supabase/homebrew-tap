class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.2/supabase_3.6.0-beta.2_darwin_arm64.tar.gz"
      sha256 "bba0bcace1908ba4ed0ab10b1158deb31477dff9f48fee1f59c5154d27c03eec"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.2/supabase_3.6.0-beta.2_darwin_amd64.tar.gz"
      sha256 "def50083e46de0828e8dd63266ec56805b84de41f359a958353539e71658f4a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.2/supabase_3.6.0-beta.2_linux_arm64.tar.gz"
      sha256 "7be9459ddbb19471926ca2c676b2db5a06a04be43a819ee9b8496c3ec10203a9"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.2/supabase_3.6.0-beta.2_linux_amd64.tar.gz"
      sha256 "be2e5e3c4e68a7adab210cdec4178c458ec1923ef50ada0a7a45e69bc6a04844"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
