import assert from 'node:assert/strict'
import { test } from 'node:test'
import { greet } from './index.ts'

test('greets without the spaces around the name', () => {
  assert.equal(greet('  Ada '), 'Hello, Ada!')
})

test('rejects an empty name', () => {
  assert.throws(() => greet(' '), TypeError)
})
