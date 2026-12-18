class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.10/supabase_3.8.0-beta.10_darwin_arm64.tar.gz"
      sha256 "51ed199bbc1410b57e5bb69fa7c0b482ffea78eaaba2fa0f80aa45f6d2335196"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.10/supabase_3.8.0-beta.10_darwin_amd64.tar.gz"
      sha256 "a107a85cc5c6de05aae726c15e9369ac4273f3c38a95719e5fe6ec131f1f7ed0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.10/supabase_3.8.0-beta.10_linux_arm64.tar.gz"
      sha256 "36c1b76e290abee9eebfff38ced155df98c93501e096b0eafffc4060bcf1c1cd"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.10/supabase_3.8.0-beta.10_linux_amd64.tar.gz"
      sha256 "4009297e1353f275d47f533eb05d47d0f6cf1266f3433c0b19f9367b8cee5875"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
