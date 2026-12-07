class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.23"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.23/supabase_3.6.0-beta.23_darwin_arm64.tar.gz"
      sha256 "933065f45aac3f999a6aa3d7334cef3504c2dd962a607422a42b65dc1ec390f5"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.23/supabase_3.6.0-beta.23_darwin_amd64.tar.gz"
      sha256 "491a88e9339bfd550b6ec1eb05140838bd10037dd7fd01f977f98c26922fc411"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.23/supabase_3.6.0-beta.23_linux_arm64.tar.gz"
      sha256 "7d85eefecca4828f8e4d736486941f2a74edc84e656a01e0d0c84d6c12a86d0b"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.23/supabase_3.6.0-beta.23_linux_amd64.tar.gz"
      sha256 "ba1542acc25adb735c8317516c5fa2ec4a7876a71645dbd4e3515034e071b1b6"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
