        OnRejected = function(Text)
            self.Busy = false
            self.Unlock.Text = "Unlock premium"
            self:Finish(Theme.Fail)
            self:Say(Text, Theme.Fail)
            Notify("Could not unlock", Text)
        end,
    })
end

if Launcher:Booting() then return Notify("Already loading", "The script is still starting. No need to run it again.") end

local Preset = PresetKey()
local SavedKey = Preset ~= "" and Preset or KeyStore:Read()
if SavedKey == "" then
    Interface.new()
else
    task.spawn(Auth.Resolve, Auth, SavedKey, {
        OnStage = function()
            Pill:Show("Checking your key", "Usually takes about 10 seconds", Theme.Accent)
        end,
        OnWait = function(Left)
            Pill:Show("Too many attempts", `Trying again by itself in {Left}s`, Theme.Warn, Left / Config.FlowAuth.Cooldown)
        end,
        OnUnlocked = function(_, _, Elapsed)
            Launcher.Closed = true
            Pill:Show("Key verified", "Starting MISAKE", Theme.Pass, 1)
            Pill:Track(1)
            Notify("Welcome back", `Signed in after {Elapsed}.`)
        end,
        OnRejected = function(Text)
            if Preset ~= "" then Notify("Could not unlock", Text) end
            Pill:Hide()
            Interface.new()
        end,
    })
end

Launcher:Listen()
