class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.14"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.14/supabase_3.5.0-beta.14_darwin_arm64.tar.gz"
      sha256 "dc572da8e1f69113e3342acdec586fb33e899141295ec2db4ae88ede674b24d4"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.14/supabase_3.5.0-beta.14_darwin_amd64.tar.gz"
      sha256 "eb79818be439b99e4ee0c7b62604ac7f9f6e81a77054a2819fcdaf453c0c0ae5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.14/supabase_3.5.0-beta.14_linux_arm64.tar.gz"
      sha256 "adb10b556a41d2190ebaa773996fe58608e369ab5953c36ee66c086dbd3953f8"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.14/supabase_3.5.0-beta.14_linux_amd64.tar.gz"
      sha256 "b47c191cea788862725324f1ff2edd548662d0ecaace54d3acbf6178c59b3316"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
