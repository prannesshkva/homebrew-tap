class Ael < Formula
  include Language::Python::Virtualenv

  desc "Universal Hybrid Frontier Context & API Accelerator powered by ISOM-R2"
  homepage "https://github.com/prannesshkva/ael"
  url "https://files.pythonhosted.org/packages/24/80/36b3c3785e3045bcca1000446670e40feef0c6713527988819a853e87f5b/ael_engine-2.3.2.tar.gz"
  sha256 "81743f9796e85b8b0a1c45cd2d195be5aaa3a9a851ca0785b65cad04402b013a"
  license "AGPL-3.0-or-later"

  depends_on "python@3.11"

  def install
    venv = virtualenv_create(libexec, "python3.11")
    system libexec/"bin/pip", "install", "--no-cache-dir", "."
    bin.install_symlink libexec/"bin/ael"
  end

  test do
    output = shell_output("#{bin}/ael info")
    assert_match "2.3.2", output
  end
end
