class Ael < Formula
  include Language::Python::Virtualenv

  desc "Universal Hybrid Frontier Context & API Accelerator powered by ISOM-R2"
  homepage "https://github.com/prannesshkva/ael"
  url "https://files.pythonhosted.org/packages/99/03/f05f6ac283392c0f146019e33e81bd707c742c97038e269e9f99fda91185/ael_engine-2.0.1.tar.gz"
  sha256 "4ae37b52a5d95a14c73a8642090b74f159eda8bc9d3e747f917fdf68904854f6"
  license "AGPL-3.0-or-later"

  depends_on "python@3.11"

  def install
    venv = virtualenv_create(libexec, "python3.11")
    system libexec/"bin/pip", "install", "--no-cache-dir", "."
    bin.install_symlink libexec/"bin/ael"
  end

  test do
    output = shell_output("#{bin}/ael info")
    assert_match "2.0.1", output
  end
end
