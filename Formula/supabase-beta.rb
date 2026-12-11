class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.4/supabase_3.7.0-beta.4_darwin_arm64.tar.gz"
      sha256 "a64a504387a4eff448ddb21890fe74c24de49fb6b075b6036544f09eab92a975"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.4/supabase_3.7.0-beta.4_darwin_amd64.tar.gz"
      sha256 "d6b2a043853f797df838ad36c3f26bd8a497ec7336979fcae3ba74c6d7a8b6f7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.4/supabase_3.7.0-beta.4_linux_arm64.tar.gz"
      sha256 "ecdf2b926fe8530046544fd4f6e25b366cc1e24c3a2eaf834e611780bb88a132"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.4/supabase_3.7.0-beta.4_linux_amd64.tar.gz"
      sha256 "85f964cc951028b8a9e413eb29f5aba5e26ad89e3018efa95a57564b85048326"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
