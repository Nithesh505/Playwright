import { test, expect } from '@playwright/test';
import { loginpage } from '../pages/login';
import { InventoryPage } from '../pages/InventoryPage';

test('Sort products by price low to high', async ({ page }) => {

    const login = new loginpage(page);
    const inventory = new InventoryPage(page);

    await login.open();
    await login.login('standard_user', 'secret_sauce');
    await inventory.addProduct('Sauce Labs Fleece Jacket')

    await inventory.removeProdouct('Sauce Labs Fleece Jacket')
    await expect(inventory.cartBadge).toHaveCount(0)
     await inventory.addProduct('Sauce Labs Fleece Jacket')
     await inventory.addProduct('Sauce Labs Bolt T-Shirt')
     await inventory.addProduct('Test.allTheThings() T-Shirt (Red)')
     await expect(inventory.cartBadge).toHaveText('3')
    await inventory.sortByLowToHigh()
    let prices = await inventory.getAllPrices()
    console.log(prices)
    const expectprices = [...prices].sort((a,b)=>a-b)
     expect(prices).toEqual(expectprices)

     
});