import assert from 'node:assert/strict'
import { readdirSync, readFileSync } from 'node:fs'
import { AstBuilder, Parser, GherkinClassicTokenMatcher } from '@cucumber/gherkin'
import { randomUUID } from 'node:crypto'
import { routes } from './routes.ts'

const directory = new URL('./features/', import.meta.url)
const files = readdirSync(directory).filter(x => x.endsWith('.feature')).sort()
export const examples = files.flatMap(file => {
  const parser = new Parser(new AstBuilder(randomUUID), new GherkinClassicTokenMatcher())
  const feature = parser.parse(readFileSync(new URL(file, directory), 'utf8')).feature
  assert(feature && feature.language === 'es')
  const story = file.slice(0, -8)
  assert(feature.tags.some(t => t.name === '@'+story))
  assert(feature.tags.some(t => t.name === '@web'))
  const rows = feature.children.map(({scenario}) => {
    assert(scenario)
    const tags = scenario.tags.map(t => t.name)
    const code = tags.find(t => t.startsWith('@E2E-'))?.slice(1)
    assert(code && code.startsWith('E2E-'+story.slice(3)+'-') && code.endsWith(scenario.name.slice(0,3)))
    assert.deepEqual(scenario.steps.map(t => t.keyword.trim()), ['Dado','Cuando','Entonces'])
    assert(scenario.steps.every(t => t.text.trim()))
    const route = routes[code]
    assert.equal(tags.includes('@recorrido'), !!route)
    assert.equal(tags.includes('@pendiente'), !route)
    return { code, scenario, route }
  })
  const bound = rows.filter(row => row.route)
  assert.equal(bound.length, 1)
  const limit = rows.find(x => x.scenario.name.includes('RNF-13'))?.scenario.steps[2].text
  const budget = limit?.match(/máximo de (\d+) acci.+? y (\d+) nivel/)
  assert(budget)
  assert.equal(bound[0].route.actions.length, Number(budget[1]))
  assert.equal(bound[0].route.depth, Number(budget[2]))
  assert(bound[0].route.expect.length > 0)
  return rows
})
assert.equal(files.length, 30)
assert.equal(examples.length, 306)
assert.equal(new Set(examples.map(x => x.code)).size, 306)
assert.equal(Object.keys(routes).length, 30)
console.log('30 características, 306 escenarios, 30 recorridos conectados y 276 pendientes de automatización')
