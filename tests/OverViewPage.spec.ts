import {test,expect} from '@playwright/test'
import { loginpage } from '../pages/login'
import { cartPage } from '../pages/cartPage'
import { InventoryPage } from '../pages/InventoryPage'
import { checkoutPage } from '../pages/checkOutPage'
import { OverViewPage } from '../pages/OverViewPage'

test('Verify Total prices of all products',async({page})=>{
    const login = new loginpage(page)
    const cart =  new cartPage(page)
    const products = new InventoryPage(page)
    const checkOutPage = new checkoutPage(page)
    const overViewPage = new OverViewPage(page)
    await login.open()
    await login.login('standard_user', 'secret_sauce')
    await products.addProduct("Sauce Labs Backpack")
    await products.addProduct("Sauce Labs Fleece Jacket")
    await products.addProduct("Sauce Labs Onesie")
    await cart.openCart()
    await expect(page).toHaveURL('https://www.saucedemo.com/cart.html')
    await cart.checkoutButton.click()  
     await expect(page).toHaveURL('https://www.saucedemo.com/checkout-step-one.html')
     await checkOutPage.userDetails('M','Nithesh','517501')
    await expect(checkOutPage.continueButton).toBeVisible()
     await checkOutPage.continueButton.click()
     await expect(page).toHaveURL('https://www.saucedemo.com/checkout-step-two.html')
     let itemsPrices : number[] =  await overViewPage.allItemsPrices()
    let tot = await overViewPage.totalItemsPrices()
    console.log('tot',tot)
     console.log("Items Prises :",itemsPrices)
    let total = 0
    for(let i = 0 ; i < itemsPrices.length ; i++){
        let price = itemsPrices[i];
        if(price !== undefined){
            total += Number(price)
        }
    }
    console.log("Total :",total)
    expect(overViewPage.itemsTotal).toHaveText(`Item total: $${total}`)

})
test('Verify Tax',async({page})=>{
    const login = new loginpage(page)
    const cart =  new cartPage(page)
    const products = new InventoryPage(page)
    const checkOutPage = new checkoutPage(page)
    const overViewPage = new OverViewPage(page)
    await login.open()
    await login.login('standard_user', 'secret_sauce')
    await products.addProduct("Sauce Labs Backpack")
    await products.addProduct("Sauce Labs Fleece Jacket")
    await cart.openCart()
    await expect(page).toHaveURL('https://www.saucedemo.com/cart.html')
    await cart.checkoutButton.click()  
     await expect(page).toHaveURL('https://www.saucedemo.com/checkout-step-one.html')
     await checkOutPage.userDetails('M','Nithesh','517501')
    await expect(checkOutPage.continueButton).toBeVisible()
     await checkOutPage.continueButton.click()
     await expect(page).toHaveURL('https://www.saucedemo.com/checkout-step-two.html')
     let itemsPrices : number[] =  await overViewPage.allItemsPrices()
    let tot = await overViewPage.totalItemsPrices()
    console.log('tot',tot)
     console.log("Items Prises :",itemsPrices)
    let total = 0
    for(let i = 0 ; i < itemsPrices.length ; i++){
        let price = itemsPrices[i];
        if(price !== undefined){
            total += Number(price)
        }
    }
    console.log("Total :",total)
    expect(overViewPage.itemsTotal).toHaveText(`Item total: $${total}`)
    let expectedTax = Number((total*8/100).toFixed(2))
    console.log("expected Tax :",expectedTax.toFixed(2))
    let Tax = await overViewPage.getTax()
    console.log("actual tax :",Tax.toFixed(2))
    expect(overViewPage.tax).toHaveText(`Tax: $${expectedTax.toFixed(2)}`)

})

test('Verify Final Total',async({page})=>{
    const login = new loginpage(page)
    const cart =  new cartPage(page)
    const products = new InventoryPage(page)
    const checkOutPage = new checkoutPage(page)
    const overViewPage = new OverViewPage(page)
    await login.open()
    await login.login('standard_user', 'secret_sauce')
    await products.addProduct("Sauce Labs Bike Light")
    await products.addProduct("Sauce Labs Bolt T-Shirt")
    await products.addProduct("Test.allTheThings() T-Shirt (Red)")
    await cart.openCart()
    await expect(page).toHaveURL('https://www.saucedemo.com/cart.html')
    await cart.checkoutButton.click()  
     await expect(page).toHaveURL('https://www.saucedemo.com/checkout-step-one.html')
     await checkOutPage.userDetails('M','Nithesh','517501')
    await expect(checkOutPage.continueButton).toBeVisible()
     await checkOutPage.continueButton.click()
     await expect(page).toHaveURL('https://www.saucedemo.com/checkout-step-two.html')
     let itemsPrices : number[] =  await overViewPage.allItemsPrices()
    let tot = await overViewPage.totalItemsPrices()
    console.log('tot',tot)
     console.log("Items Prises :",itemsPrices)
    let total = 0
    for(let i = 0 ; i < itemsPrices.length ; i++){
        let price = itemsPrices[i];
        if(price !== undefined){
            total += Number(price)
        }
    }
    console.log("Total :",total)
    expect(overViewPage.itemsTotal).toHaveText(`Item total: $${total}`)
    let expectedTax = Number((total*8/100).toFixed(2))
    console.log("expected Tax :",expectedTax)
    let Tax = await overViewPage.getTax()
    console.log("actual tax :",Tax)
    expect(overViewPage.tax).toHaveText(`Tax: $${expectedTax}`)
    let expectedFinalTotal = Number(total+expectedTax)
    console.log("Expected final Total :",expectedFinalTotal)
    let actualFinalTotal = await overViewPage.getfinalTotal()
    console.log("acutual Final total :",actualFinalTotal)
    expect(overViewPage.finalTotal).toHaveText(`Total: $${expectedFinalTotal}`)

})