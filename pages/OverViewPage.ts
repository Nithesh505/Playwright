import {Page, Locator} from '@playwright/test'
export class OverViewPage{
    readonly page : Page
    readonly productsPrices : Locator
    readonly itemsTotal : Locator
    readonly tax : Locator
    readonly finalTotal : Locator
    constructor(page : Page){
        this.page = page
        this.productsPrices = page.locator('.inventory_item_price')
        this.itemsTotal  = page.locator('.summary_subtotal_label')
        this.tax = page.locator('.summary_tax_label')
        this.finalTotal = page.locator('.summary_total_label')
    }
    async allItemsPrices() : Promise<number[]>{
       const allPrices =  await this.productsPrices.allTextContents()
       return  allPrices.map(price =>Number(price.replace('$','')))
    }
    async totalItemsPrices()  {
        const total = await this.itemsTotal.textContent()
        return total?.replace('Item total: $','')
    }
    async getTax() : Promise<number> {
        let tax = await this.tax.textContent()
        return Number(tax?.replace('Tax: $',""))
    }
    async getfinalTotal() : Promise<number>{
        let finaltotal = await this.finalTotal.textContent()
        return Number(finaltotal?.replace('Total: $',''))
    }
}
