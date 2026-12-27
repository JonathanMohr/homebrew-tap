class Phx < Formula
    desc "Disk-image creation and manipulation"
    homepage "https://github.com/JonathanMohr/PHX"

    url "https://github.com/JonathanMohr/PHX/archive/refs/tags/v0.1.0-alpha.4.tar.gz"
    sha256 "0dcb28e583d93eb2147f2d4d36b048b22bc67418449e69be029ee6295ef16d30"

    license all_of: [
        "Apache-2.0",
        "MIT",
        "Unicode-DFS-2016"
    ]

  bottle do
    root_url "https://github.com/JonathanMohr/homebrew-tap/releases/download/phx-8"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "c7aaa3389662fa8206fb9793033005d336563372cf7bc14129c3d36053339faa"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "534b5caff558ec2d337a92d0fd7108735d4ffa172f4d53934d0ccd3a545cf8ee"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "42b4d3aff3c83cd9d5e29a9b9de6c04bd9575e9e0b6238d74793200c1bba0fbf"
  end

    depends_on "nasm" => :build
    depends_on "llvm" => :build
    depends_on "lld" => :build
    depends_on "python@3.12" => :build

    version "v0.1.0-alpha.4"

    def install
        # set PATH
        ENV.prepend_path "PATH", Formula["llvm"].opt_bin
        ENV.prepend_path "PATH", Formula["lld"].opt_bin
        
        # build
        build_arguments = ["-t", "none", "--no-root", "-v", version]
        build_arguments << "--local" unless build.bottle?

        system "python3", "-m", "build", *build_arguments

        # Install dist/
        prefix.install Dir["dist/*"]
    end

    test do
        system "#{bin}/phx", "--version"
    end

end
