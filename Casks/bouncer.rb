cask "bouncer" do
  version "0.9.0"
  sha256 "514eb7e037f42039882d155ca373cef29ba82cfa8061633a54a635edc6d495ee"

  url "https://github.com/fstermann/bouncer/releases/download/v#{version}/Bouncer-#{version}.dmg"
  name "Bouncer"
  desc "Menu bar app for hidden icons, todos, notes, windows and Claude"
  homepage "https://github.com/fstermann/bouncer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Bouncer.app"

  # Marks the install so Bouncer defers updates to `brew upgrade` and keeps Sparkle off.
  postflight_steps do
    run "/usr/bin/defaults",
        args:           ["write", "com.bouncer.app", "InstalledViaHomebrew", "-bool", "true"],
        writable_paths: "Library/Preferences",
        writable_base:  :home
  end

  # Clear the marker on removal so a later direct download isn't misread as brew-managed.
  uninstall_postflight_steps do
    run "/usr/bin/defaults",
        args:           ["delete", "com.bouncer.app", "InstalledViaHomebrew"],
        must_succeed:   false,
        writable_paths: "Library/Preferences",
        writable_base:  :home
  end

  uninstall quit: "com.bouncer.app"

  zap trash: "~/Library/Preferences/com.bouncer.app.plist"
end
