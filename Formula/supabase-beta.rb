class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.19"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.19/supabase_3.6.0-beta.19_darwin_arm64.tar.gz"
      sha256 "65aec6d0228b4422574bff22037de8e8d1d82aaf644acba79e07319c20deddae"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.19/supabase_3.6.0-beta.19_darwin_amd64.tar.gz"
      sha256 "4fc4c5cc5cfa1bef5a107896cc29e027626dca3fe465438abcfccbf9fad36de1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.19/supabase_3.6.0-beta.19_linux_arm64.tar.gz"
      sha256 "16047f05f29638d45bcf09ad543d385820b1db02b4cbedda638fb1b63b0f0ecd"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.19/supabase_3.6.0-beta.19_linux_amd64.tar.gz"
      sha256 "7efa35965ce7d77b84c1eef3bbf3e29fecd6c18858eb2d474990bf70e2ad05ba"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
