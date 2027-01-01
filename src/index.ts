/** Returns a greeting for `name`, without the spaces around it. */
export function greet(name: string): string {
  const trimmed = name.trim()
  if (!trimmed) throw new TypeError('The name is empty')
  return `Hello, ${trimmed}!`
}
