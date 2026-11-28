import {Page , Locator} from '@playwright/test'
export class cartPage{
    readonly page : Page
    readonly cartItems : Locator
    readonly checkoutButton : Locator
    constructor(page : Page){
        this.page = page
        this.cartItems = page.locator(".cart_item")
        this.checkoutButton = page.locator("#checkout")
    }
    async openCart(){
        await this.page.locator(".shopping_cart_link").click()
    }
    async removeProductFromCart(productName : string){
        const product = this.cartItems.filter({
            hasText : productName
        })
        await product.locator('button').click()
        // const product = this.products.filter({
        //     hasText : productName
        // })
        // await product.locator('button').click()
    }
}