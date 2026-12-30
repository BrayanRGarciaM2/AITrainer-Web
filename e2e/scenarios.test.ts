import test from 'node:test'
import { examples } from './verify.ts'
import { exercise } from './driver.ts'

for (const {code,scenario,route} of examples) {
  const name = code+' · '+scenario.name
  if (!route) {
    test.todo(name)
    continue
  }
  test(name, {timeout: 180000}, async context => {
    for (const step of scenario.steps) context.diagnostic(step.keyword+step.text)
    await exercise(code, route)
  })
}
