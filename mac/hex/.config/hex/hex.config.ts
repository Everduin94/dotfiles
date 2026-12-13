import { defineHexConfig } from "@hex/commands"
import { execFile } from "node:child_process"

// Route a dictation to the Pi listening on the dictate socket (`/dictate`).
// Only a dictation whose first word is "execute" is routed; anything else
// pastes normally. When nothing listens, a notification says so and the
// transcript pastes as usual instead of being lost.
const SOCKET = "/Users/erik/.pi/agent/pi-dictate.sock"

const run = (file: string, args: string[], input?: string) =>
  new Promise<void>((resolve, reject) => {
    execFile(file, args, input === undefined ? {} : { input }, (error) =>
      error ? reject(error) : resolve(),
    )
  })

export default defineHexConfig({
  transformations: {
    "send-to-pi": {
      name: "Send to Pi",
      description: "Say “execute …” to send the rest of the dictation to the Pi listening on the dictate socket",
      timeout: 5000,
      transform: async (text) => {
        const match = text.match(/^\s*execute\b[\s,.:;!?-]*(.+)$/i)
        if (!match) return text
        const payload = match[1].trim()
        // A bare "execute." with nothing after it is not a command.
        if (!/[A-Za-z0-9]/.test(payload)) return text
        try {
          await run("/usr/bin/nc", ["-U", "-w", "2", SOCKET], `${payload}\n`)
          return ""
        } catch {
          await run("/usr/bin/osascript", [
            "-e",
            'display notification "No Pi is listening on the dictate socket" with title "Hex → Pi"',
          ]).catch(() => {})
          return text
        }
      },
    },
  },
})
