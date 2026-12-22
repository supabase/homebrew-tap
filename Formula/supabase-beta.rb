class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.8.0-beta.21"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.21/supabase_3.8.0-beta.21_darwin_arm64.tar.gz"
      sha256 "9c55752f67a7525997b1d8804134138fbad0ef1adf2605e66b6bbb3df9e74e86"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.21/supabase_3.8.0-beta.21_darwin_amd64.tar.gz"
      sha256 "52e5ab3153ed44b0406ed6de783272f8fd548fd5bafe41b0367b794729e28951"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.21/supabase_3.8.0-beta.21_linux_arm64.tar.gz"
      sha256 "fca96bb47494628a2de71d6c60b06574e111bedc80396061608414fdc9b98ac4"
    else
      url "https://github.com/supabase/cli/releases/download/v3.8.0-beta.21/supabase_3.8.0-beta.21_linux_amd64.tar.gz"
      sha256 "999c850afab0101486164465b5db730356c1b2313a979478ece8d96b0067e6cb"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
