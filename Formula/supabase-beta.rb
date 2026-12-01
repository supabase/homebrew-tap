class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.5.0-beta.18"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.18/supabase_3.5.0-beta.18_darwin_arm64.tar.gz"
      sha256 "99510b164d6d08d63a306e0ebf2b59887f402e70cea0cdc1a3224ed0a85b12af"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.18/supabase_3.5.0-beta.18_darwin_amd64.tar.gz"
      sha256 "b85031999f45e36d4394f8d97f3494803a1c73333119080641314895cf44fd2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.18/supabase_3.5.0-beta.18_linux_arm64.tar.gz"
      sha256 "188480fa4077eceb0c89ec489ce5dcca5c57bb55d951665f6c72640e92bd5f54"
    else
      url "https://github.com/supabase/cli/releases/download/v3.5.0-beta.18/supabase_3.5.0-beta.18_linux_amd64.tar.gz"
      sha256 "61a076ba445a2e394ef747cdda1080369e73b977e8806830f1e99bcd654005bd"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
