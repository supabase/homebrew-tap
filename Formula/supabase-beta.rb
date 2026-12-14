class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.6/supabase_3.7.0-beta.6_darwin_arm64.tar.gz"
      sha256 "fa60a78efde3590ad87d9142bcd1289000c849445d979982a8a4535eb362be00"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.6/supabase_3.7.0-beta.6_darwin_amd64.tar.gz"
      sha256 "6e9666e4dd7d3661ca0744bea8ee0bb0adf99afa4f1b724b23b708b60d78f1eb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.6/supabase_3.7.0-beta.6_linux_arm64.tar.gz"
      sha256 "8b31ba7477699c072025d3a272956584075d2d5a507a86b01e3eacb36daa7627"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.6/supabase_3.7.0-beta.6_linux_amd64.tar.gz"
      sha256 "b13b86fd78319251f10221bb3e6b096b4ddfc54bd5b01a7331dc82fd1004a57a"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
