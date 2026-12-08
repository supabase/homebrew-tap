class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.33"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.33/supabase_3.6.0-beta.33_darwin_arm64.tar.gz"
      sha256 "4b7be1bc598c12b8a18e28c0d6efc8fe71092baae86b4aac86555e50509e55ad"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.33/supabase_3.6.0-beta.33_darwin_amd64.tar.gz"
      sha256 "a41f9f845d116c47f1801c468ef2368e07c9ddabe9a98f3afbd604f436a4ca76"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.33/supabase_3.6.0-beta.33_linux_arm64.tar.gz"
      sha256 "d978fca13be84b5548c9cba3a6ccc6d9cd60542aeecf560a5f1c5b09ef4d53b7"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.33/supabase_3.6.0-beta.33_linux_amd64.tar.gz"
      sha256 "2084eecb96f042e6ecb52dbafae54bb78fb8d6cb4c1d883f7a7f7bc6131e7c75"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
