import { Page , Locator } from "@playwright/test";
export class checkoutPage{
    readonly page : Page
    readonly continueButton : Locator
    constructor(page : Page){
        this.page = page
        this.continueButton = page.locator('#continue')
       
    }
    async userDetails(firstName : string , lastName : string , postolCode : string){
        await this.page.locator('#first-name').fill(firstName)
        await this.page.locator('#last-name').fill(lastName)
        await this.page.locator('#postal-code').fill(postolCode)
    }

}