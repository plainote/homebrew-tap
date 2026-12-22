# Written by plainote/vesper's scripts/dev-release; each release replaces it.
cask "vesper-dev" do
  version "0.0.825"
  sha256 "1a3dbe680f1a663cb482f05b38ba97e3f0c4edaaa186ff357f1146caa22dd8b5"

  url "https://github.com/plainote/vesper-releases/releases/download/v#{version}/Vesper-Dev-#{version}.zip"
  name "Vesper Dev"
  desc "Development build of Vesper, the command bar"
  homepage "https://github.com/plainote/vesper"

  depends_on macos: ">= :ventura"

  app "Vesper Dev.app"

  # The owner, Dec 20, 2026: "brew script should handle quarantine" (ADR-0096). Only this app's
  # installed bundle, by its exact path; the sha256 above still pins the download. An absent
  # mark or a failing tool never fails the install (system_command doesn't require success).
  postflight do
    system_command "/usr/bin/xattr",
                   args:         ["-dr", "com.apple.quarantine", "#{appdir}/Vesper Dev.app"],
                   print_stderr: false
  end
end
