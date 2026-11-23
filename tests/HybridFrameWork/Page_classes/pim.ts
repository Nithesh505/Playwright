import{Page} from '@playwright/test'
import{WebPage} from '../CommonData/CommonUI'
import Json from '../PageLocators/pim.json'
export class  PIM{
    web : WebPage
    page : Page
    constructor(page : Page){
    this.page = page
    this.web = new WebPage(page)
    }
   async verifyLogo(){
    await this.web.visible(Json.DLogo)
    
    }
    async GetText(){
    await this.web.gettext(Json.Text)
    }
   async PIMHover(){
     await   this.web.hoverData(Json.Hover)
    }
   async AddEmp(){
     await   this.web.clickData(Json.click)
    }
}