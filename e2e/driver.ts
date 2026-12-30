import assert from 'node:assert/strict'
import { chromium } from 'playwright'
import type { Route } from './routes.ts'

const internal = /\b(?:HU|CU|RF|RNF|E2E)[ -]*\d+\b/i
const literal = (s: string) => new RegExp(s.replace(/[.*+?^${}()|[\]\\]/g,'\\$&'), 'i')

export async function exercise(code: string, route: Route) {
  const base = process.env.E2E_URL
  assert(base, 'Falta E2E_URL. Se requiere el cliente React de pruebas con escenarios aislados.')
  const url = new URL(base)
  assert(['localhost','127.0.0.1','[::1]'].includes(url.hostname))
  url.searchParams.set('fixture',route.fixture)
  const browser = await chromium.launch({channel:process.env.CHROME_CHANNEL})
  try {
    const page = await browser.newPage({ viewport:{width:1366,height:900} })
    page.setDefaultTimeout(6000)
    await page.goto(url.href)
    const visible = async (label: string) => {
      const hit = page.getByText(literal(label)).filter({visible:true}).first()
      await hit.waitFor({state:'visible'})
    }
    const check = async () => {
      const body = page.locator('body')
      assert.doesNotMatch([await page.title(),await body.innerText(),await body.ariaSnapshot()].join('\n'),internal)
    }
    await visible(route.start)
    await check()
    for (const action of route.actions) {
      const name = literal(action)
      const choices = (['button','link','radio','switch','tab','checkbox'] as const)
        .map(role => page.getByRole(role,{name})).reduce((a,b)=>a.or(b))
      await choices.filter({visible:true}).click()
      await check()
    }
    for (const text of route.expect) await visible(text)
    await check()
  } finally { await browser.close() }
}
