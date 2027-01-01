// Fails when a Markdown file links to a local file that does not exist.
import { existsSync, readdirSync, readFileSync } from 'node:fs'
import { dirname, join, resolve } from 'node:path'

const skip = new Set(['.git', 'node_modules', 'target', 'dist', 'build', 'vendor', '.venv'])
const errors = []

function check(dir) {
  for (const entry of readdirSync(dir, { withFileTypes: true })) {
    const file = join(dir, entry.name)
    if (entry.isDirectory()) {
      if (!skip.has(entry.name)) check(file)
      continue
    }
    if (!entry.name.endsWith('.md')) continue
    const text = readFileSync(file, 'utf8').replace(/```[\s\S]*?```|`[^`\n]*`/g, '')
    for (const [, href] of text.matchAll(/(?:\]\(|(?:src|href|srcset)=")([^"\s)]+)/g)) {
      const path = href.split(/[?#]/)[0]
      if (!path || /^(?:[a-z]+:|\/\/)/i.test(path)) continue
      if (!existsSync(resolve(dirname(file), decodeURIComponent(path))))
        errors.push(`${file}: ${path}`)
    }
  }
}

check('.')
if (errors.length) {
  console.error(`Broken local links:\n${errors.join('\n')}`)
  process.exitCode = 1
}
