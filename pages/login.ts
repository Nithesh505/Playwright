import { Page , Locator } from "@playwright/test";

export class loginpage{
    page : Page
    readonly username : Locator
    readonly password : Locator
    readonly loginbutton : Locator
    readonly errormessage : Locator
     constructor(page : Page){
        this.page = page
        this.username = page.locator("//input[@type='text']")
        this.password = page.locator("#password")
        this.loginbutton = page.locator("#login-button")
        this.errormessage = page.locator("[data-test='error']")

    }
    async open(){
        await this.page.goto('https://www.saucedemo.com/')
    }
    async login(username : string , password : string){
       await this.username.fill(username)
       await this.password.fill(password)
       await this.loginbutton.click()
    }

}