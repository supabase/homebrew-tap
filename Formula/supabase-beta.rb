class SupabaseBeta < Formula
  desc "Supabase CLI"
  homepage "https://supabase.com"
  version "3.6.0-beta.28"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.28/supabase_3.6.0-beta.28_darwin_arm64.tar.gz"
      sha256 "b87634ca33bc4220b71d5b87cc26dbeed039e4a9ccd31ef324d566576c0c0c2c"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.28/supabase_3.6.0-beta.28_darwin_amd64.tar.gz"
      sha256 "b34c431f0e59dd868d417203cc922a2ae6a0ccfd10647ca92c70fc84817247fc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.28/supabase_3.6.0-beta.28_linux_arm64.tar.gz"
      sha256 "26d7bf3dca978f57c5a51612ef503a0807a6ef9a6920f69fbbbe2fdd7469775e"
    else
      url "https://github.com/supabase/cli/releases/download/v3.6.0-beta.28/supabase_3.6.0-beta.28_linux_amd64.tar.gz"
      sha256 "282635156234446e41b83e4816bbfefcea17acba651e42ec991336bda12c7879"
    end
  end

  def install
    bin.install "supabase"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/supabase --version")
  end
end
