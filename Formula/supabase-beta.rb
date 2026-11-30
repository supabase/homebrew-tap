class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.17"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.17/supabase_3.5.0-beta.17_darwin_arm64.tar.gz"
      sha256 "66d8acbbe51eb940eb15c3110566cb70ec1c4a33f85e8287096b442b46ea2ab1"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.17/supabase_3.5.0-beta.17_darwin_amd64.tar.gz"
      sha256 "7f0ce7f7d90e0cfe0dd66f520b8c8bb75a2222f3e4618f4dc511bc58d0119bb0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.17/supabase_3.5.0-beta.17_linux_arm64.tar.gz"
      sha256 "3514404cb30189184aebabfa8add0b4d3603a7cce4394105ec2a52d190b9690c"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.17/supabase_3.5.0-beta.17_linux_amd64.tar.gz"
      sha256 "144a1cd4f01c09f5db791e9e1d55381b2503f84c357dd892c12f935a0d5bdd6f"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
