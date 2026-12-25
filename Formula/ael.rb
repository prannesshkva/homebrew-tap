class Ael < Formula
  include Language::Python::Virtualenv

  desc "Universal Hybrid Frontier Context & API Accelerator powered by ISOM-R2"
  homepage "https://github.com/prannesshkva/ael"
  url "https://files.pythonhosted.org/packages/ec/87/5420522419681b88fd5b676c78afda51bd008005bc0c9824244756ac2c89/ael_engine-2.2.0.tar.gz"
  sha256 "c1122b02309bcd972fd7ee0b5465c020abb0be2c2ba1a26446c9aa330306b8a1"
  license "AGPL-3.0-or-later"

  depends_on "python@3.11"

  def install
    venv = virtualenv_create(libexec, "python3.11")
    system libexec/"bin/pip", "install", "--no-cache-dir", "."
    bin.install_symlink libexec/"bin/ael"
  end

  test do
    output = shell_output("#{bin}/ael info")
    assert_match "2.2.0", output
  end
end
