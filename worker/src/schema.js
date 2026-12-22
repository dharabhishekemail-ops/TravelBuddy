// Lina's action declarations (WP-03 typed action schema, DAT-04).  The server keeps its own copy,
// app_tools.json, generated from the app (app/test/core/tool_declarations_fixture_test.dart) and checked
// here by the tests.  The app only names the actions it has; their descriptions and parameters always come
// from the server's copy, so a modified app cannot add instructions for Lina or unknown functions.

import APP_TOOLS from './app_tools.json' with { type: 'json' };

export const LIMITS = {
  maxTools: 64,
  nameMax: 128,
  descriptionMax: 600,
  maxParams: 16,
  paramDescriptionMax: 300,
  maxChoices: 64,
  choiceMax: 40,
};

// The app's names are group.verb (for example help.emergency); Google allows letters, digits, _ : . -.
const NAME = /^[a-z][a-zA-Z]*\.[a-z][a-zA-Z]*$/;
const PARAM = /^[a-zA-Z][a-zA-Z0-9]*$/;
const TYPES = new Set(['string', 'integer', 'number', 'boolean', 'array']);

class SchemaError extends Error {}

function fail(msg) {
  throw new SchemaError(msg);
}

function plainObject(v) {
  return v !== null && typeof v === 'object' && !Array.isArray(v);
}

function checkParam(tool, name, p) {
  if (!PARAM.test(name)) fail(`${tool}: bad parameter name`);
  if (!plainObject(p)) fail(`${tool}.${name}: not an object`);
  const allowed = new Set(['type', 'description', 'enum', 'items', 'nullable', 'format']);
  for (const k of Object.keys(p)) if (!allowed.has(k)) fail(`${tool}.${name}: unexpected ${k}`);
  if (!TYPES.has(p.type)) fail(`${tool}.${name}: bad type`);
  if (p.description !== undefined &&
      (typeof p.description !== 'string' || p.description.length > LIMITS.paramDescriptionMax)) {
    fail(`${tool}.${name}: bad description`);
  }
  if (p.enum !== undefined) {
    if (!Array.isArray(p.enum) || p.enum.length > LIMITS.maxChoices ||
        !p.enum.every((c) => typeof c === 'string' && c.length > 0 && c.length <= LIMITS.choiceMax)) {
      fail(`${tool}.${name}: bad choices`);
    }
  }
  if (p.type === 'array') {
    if (!plainObject(p.items) || p.items.type !== 'string' || Object.keys(p.items).length !== 1) {
      fail(`${tool}.${name}: arrays hold strings only`);
    }
  } else if (p.items !== undefined) {
    fail(`${tool}.${name}: items on a non-array`);
  }
  if (p.nullable !== undefined && typeof p.nullable !== 'boolean') fail(`${tool}.${name}: bad nullable`);
  if (p.format !== undefined && p.format !== 'date') fail(`${tool}.${name}: bad format`);
}

/** Returns the declarations, checked, or throws SchemaError with the first problem. */
export function checkTools(tools) {
  if (!Array.isArray(tools) || tools.length === 0) fail('tools must be a non-empty list');
  if (tools.length > LIMITS.maxTools) fail('too many tools');
  const seen = new Set();
  return tools.map((t) => {
    if (!plainObject(t)) fail('a tool is not an object');
    for (const k of Object.keys(t)) {
      if (!['name', 'description', 'parameters'].includes(k)) fail(`unexpected tool field ${k}`);
    }
    const { name, description, parameters } = t;
    if (typeof name !== 'string' || name.length > LIMITS.nameMax || !NAME.test(name)) fail('bad tool name');
    if (seen.has(name)) fail(`${name}: declared twice`);
    seen.add(name);
    if (typeof description !== 'string' || description.length === 0 ||
        description.length > LIMITS.descriptionMax) {
      fail(`${name}: bad description`);
    }
    if (!plainObject(parameters) || parameters.type !== 'object' || !plainObject(parameters.properties)) {
      fail(`${name}: parameters must be an object schema`);
    }
    for (const k of Object.keys(parameters)) {
      if (!['type', 'properties', 'required'].includes(k)) fail(`${name}: unexpected ${k}`);
    }
    const props = Object.entries(parameters.properties);
    if (props.length > LIMITS.maxParams) fail(`${name}: too many parameters`);
    for (const [pn, p] of props) checkParam(name, pn, p);
    const required = parameters.required ?? [];
    if (!Array.isArray(required) || !required.every((r) => typeof r === 'string' && r in parameters.properties)) {
      fail(`${name}: required names an unknown parameter`);
    }
    return { name, description, parameters: { type: 'object', properties: parameters.properties, required } };
  });
}

/**
 * The server's declarations for the action names the app says it has.  Names the server does not know
 * (an app newer than this server) are left out and listed in `missing`, so Lina simply cannot use them.
 */
export function pickTools(names, known = APP_TOOLS) {
  if (!Array.isArray(names) || names.length === 0) fail('actions must be a non-empty list of names');
  if (names.length > LIMITS.maxTools) fail('too many actions');
  if (!names.every((n) => typeof n === 'string' && n.length <= LIMITS.nameMax && NAME.test(n))) {
    fail('bad action name');
  }
  const byName = new Map(known.map((t) => [t.name, t]));
  const wanted = [...new Set(names)];
  const tools = wanted.filter((n) => byName.has(n)).map((n) => byName.get(n));
  if (tools.length === 0) fail('no known actions');
  return { tools, missing: wanted.filter((n) => !byName.has(n)) };
}

export { APP_TOOLS, SchemaError };
