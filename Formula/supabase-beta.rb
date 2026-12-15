class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.22"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.22/supabase_3.7.0-beta.22_darwin_arm64.tar.gz"
      sha256 "ac07a44c9468a09454fe8a1a4ad352777418272d986914a1e2e24ef6b283ef90"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.22/supabase_3.7.0-beta.22_darwin_amd64.tar.gz"
      sha256 "54cd08caa8e1836be419102ef7027e6416179e01cd08a180a6900cda094d9555"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.22/supabase_3.7.0-beta.22_linux_arm64.tar.gz"
      sha256 "1b2c4701836ad191fee98b5429b70ea945b6ff10389a01089debce22189efc63"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.22/supabase_3.7.0-beta.22_linux_amd64.tar.gz"
      sha256 "974b3c364793b2b8ddc0722146a6f0f3a85c910e7168cec11dd1c264cadab7bf"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
