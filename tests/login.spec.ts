import {test , expect , Page } from '@playwright/test'
import { loginpage } from '../pages/login'
import { execPath } from 'node:process'
import { log } from 'node:console'
  
test.beforeEach("Open the Website", async({page})=>{
  const login = new loginpage(page)
    await login.open()
})
test("Valid login", async({page})=>{
     const login = new loginpage(page)
    await login.login("standard_user","secret_sauce")
    await expect(page).toHaveURL("https://www.saucedemo.com/inventory.html")
})
test("Verify Error Message", async({page})=>{
    const login = new loginpage(page)
    await login.login("user-name","secret_sauce")
    await expect(login.errormessage).toBeVisible()
    await expect(page).toHaveURL("https://www.saucedemo.com/")
    await page.waitForTimeout(3000)
})
test("Verify Empty username", async({page})=>{
    const login = new loginpage(page)
    await login.login('',"secret_sauce")
    await expect(login.errormessage).toHaveText('Epic sadface: Username is required')
    await expect(page).toHaveURL("https://www.saucedemo.com/")
    await page.waitForTimeout(3000)
})
test("Verify Empty passowrd", async({page})=>{
    const login = new loginpage(page)
    await login.login('standard_user',"")
    await expect(login.errormessage).toHaveText('Epic sadface: Password is required')
    await expect(page).toHaveURL("https://www.saucedemo.com/")
    await page.waitForTimeout(3000)

})
test("Verify Empty Username & Empty password ", async({page})=>{
    const login = new loginpage(page)
    await login.login("","")
    await expect(login.errormessage).toHaveText('Epic sadface: Username is required')
    await expect(page).toHaveURL("https://www.saucedemo.com/")
    await page.waitForTimeout(3000)

})
