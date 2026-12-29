class AgentBoundaryAudit < Formula
  desc "Zero-dependency static security scanner for MCP servers and LLM eval variance"
  homepage "https://alexander-constanza.vercel.app/cli"
  url "https://github.com/alexander-constanza/agent-boundary-audit/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "6a7fcdc3085e6ce4a77f34bf375583862024efe631eeb81907c7fc895d8a4804"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "agent_boundary_audit"
    (bin/"agent-boundary-audit").write <<~SH
      #!/bin/bash
      PYTHONPATH="#{libexec}" exec "#{Formula["python@3.12"].opt_bin}/python3.12" -m agent_boundary_audit.cli "$@"
    SH
    chmod 0755, bin/"agent-boundary-audit"
  end

  test do
    assert_match "agent-boundary-audit", shell_output("#{bin}/agent-boundary-audit --help")
  end
end
