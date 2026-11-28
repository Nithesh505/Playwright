import {Page , Locator} from '@playwright/test'
export class CheckOutFinal{
    readonly page : Page
    readonly backToProducctsButton : Locator
    readonly PdfButton : Locator
    constructor(page : Page){
        this.page = page
        this.backToProducctsButton = page.locator('#back-to-products')
        this.PdfButton = page.locator('#generate-pdf-order')
    }
   
    
}