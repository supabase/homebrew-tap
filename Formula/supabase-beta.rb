class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.1-beta.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.1-beta.1/supabase_3.8.1-beta.1_darwin_arm64.tar.gz"
      sha256 "89710bc1a04e5d75243aa9cc926c6b750cbd5f84f8e804973db61be24e681378"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.1-beta.1/supabase_3.8.1-beta.1_darwin_amd64.tar.gz"
      sha256 "6c32a81850c91e59b2d21d3bbc73f1199e627febcc5a4b9ebc5174dca30d2647"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.1-beta.1/supabase_3.8.1-beta.1_linux_arm64.tar.gz"
      sha256 "1c7e6b1cd092c31119e4a009e5e51c09b71a01d875eb5e063a8b7c1c6470f2eb"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.1-beta.1/supabase_3.8.1-beta.1_linux_amd64.tar.gz"
      sha256 "69d7c9f25d078b2af57c2a7c3dfe0722daff539bb033cd03344954df805f5043"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
