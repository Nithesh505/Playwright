import { Page, Locator } from '@playwright/test';
import { Result } from 'pg';

export class InventoryPage {

    readonly page: Page;
    readonly products: Locator;
    readonly prices: Locator;
    readonly cartBadge: Locator;
    readonly sortDropdown: Locator;

    constructor(page : Page){
        this.page = page
        this.products = page.locator('.inventory_item')
        this.prices = page.locator('.inventory_item_price')
        this.cartBadge = page.locator('.shopping_cart_badge')
        this.sortDropdown = page.locator('.product_sort_container')

    }
    async addProduct(productName : string){
        const product = this.products.filter({
            hasText : productName
        })
        await product.locator("button").click()
    }
    async removeProdouct(productName : string){
        const product = this.products.filter({
            hasText : productName
        })
        await product.locator('button').click()
    }
    async sortByLowToHigh(){
      await  this.sortDropdown.click()
       await this.sortDropdown.selectOption("lohi")
    }
    async getAllPrices() : Promise<number[]> {
       const priceTxt = await this.prices.allTextContents()
      let a =  priceTxt.map(price => Number(price.replace('$',"")))
      return a
    }

}