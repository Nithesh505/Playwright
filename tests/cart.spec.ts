import {test,expect} from '@playwright/test'
import { loginpage } from '../pages/login'
import { cartPage } from '../pages/cartPage'
import { InventoryPage } from '../pages/InventoryPage'

test('Verify Cart Page',async({page})=>{
    const login = new loginpage(page)
    const cart =  new cartPage(page)
    const products = new InventoryPage(page)
    await login.open()
    await login.login('standard_user', 'secret_sauce')
    await products.addProduct("Sauce Labs Backpack")
    await products.addProduct("Sauce Labs Fleece Jacket")
    await products.addProduct("Sauce Labs Onesie")
    await cart.openCart()
    await expect(page).toHaveURL('https://www.saucedemo.com/cart.html')
    await cart.removeProductFromCart("Sauce Labs Onesie")
    await cart.checkoutButton.click()

})