import assert from 'node:assert/strict';
import { test } from 'node:test';

import { APP_TOOLS, LIMITS, SchemaError, checkTools, pickTools } from '../src/schema.js';
import { appTools } from './helpers.js';

test('the server\'s own copy of the app\'s declarations is well formed', () => {
  const tools = appTools();
  assert.ok(tools.length >= 30);
  assert.deepEqual(APP_TOOLS, tools);
  assert.deepEqual(checkTools(tools), tools.map((t) => ({ ...t, parameters: { ...t.parameters,
    required: t.parameters.required ?? [] } })));
});

test('pickTools: known names only, in the app\'s order, unknown ones listed', () => {
  const { tools, missing } = pickTools(['help.emergency', 'trip.list', 'help.emergency', 'wallet.pay']);
  assert.deepEqual(tools.map((t) => t.name), ['help.emergency', 'trip.list']);
  assert.deepEqual(missing, ['wallet.pay']);
  for (const bad of [undefined, [], 'trip.list', [1], ['Trip.list'], ['a'.repeat(200)], ['wallet.pay'],
    Array.from({ length: LIMITS.maxTools + 1 }, () => 'trip.list')]) {
    assert.throws(() => pickTools(bad), SchemaError, JSON.stringify(bad)?.slice(0, 40));
  }
});

const one = (over = {}, param = { type: 'string', description: 'd' }) => [{
  name: 'trip.list',
  description: 'Lists trips.',
  parameters: { type: 'object', properties: { tripId: param }, required: [] },
  ...over,
}];

test('a declaration outside the app\'s shape is refused', () => {
  const bad = [
    [],
    'tools',
    [null],
    one({ name: 'rm -rf' }),
    one({ name: 'tripList' }),
    one({ name: 'trip.list', extra: 1 }),
    one({ description: '' }),
    one({ description: 'x'.repeat(LIMITS.descriptionMax + 1) }),
    one({ parameters: { type: 'string', properties: {} } }),
    one({ parameters: { type: 'object', properties: {}, additionalProperties: true } }),
    one({ parameters: { type: 'object', properties: {}, required: ['ghost'] } }),
    one({}, { type: 'object' }),
    one({}, { type: 'string', pattern: '.*' }),
    one({}, { type: 'string', description: 'x'.repeat(LIMITS.paramDescriptionMax + 1) }),
    one({}, { type: 'string', enum: [''] }),
    one({}, { type: 'string', enum: Array.from({ length: LIMITS.maxChoices + 1 }, (_, i) => `c${i}`) }),
    one({}, { type: 'array', items: { type: 'object' } }),
    one({}, { type: 'string', items: { type: 'string' } }),
    one({}, { type: 'string', format: 'email' }),
    one({}, { type: 'string', nullable: 'yes' }),
    [...one(), ...one()],
  ];
  for (const [i, tools] of bad.entries()) {
    assert.throws(() => checkTools(tools), SchemaError, `case ${i}`);
  }
});
