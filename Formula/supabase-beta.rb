class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.7.0-beta.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.9/supabase_3.7.0-beta.9_darwin_arm64.tar.gz"
      sha256 "a77731f7d58115ae47e72a7076e35c201ac7029343642322c740f48569549f16"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.9/supabase_3.7.0-beta.9_darwin_amd64.tar.gz"
      sha256 "563fdba5c5b016648371f5376ce59d05468dabf8ad62587e1830cd003173d43a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.9/supabase_3.7.0-beta.9_linux_arm64.tar.gz"
      sha256 "e547bf33f45ebb1f75eb5ef7abe92fffe5bda63ae3243fd46c730c5e52ca8f11"
    else
      url "https://github.com/supabase/cli/releases/download/v3.7.0-beta.9/supabase_3.7.0-beta.9_linux_amd64.tar.gz"
      sha256 "af257fb53b9655612258759cdbd786738b59c74dde8d6efe9cc916d27db19519"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
