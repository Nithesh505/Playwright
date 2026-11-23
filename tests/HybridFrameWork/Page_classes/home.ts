import {Page} from '@playwright/test'
import {WebPage} from '../CommonData/CommonUI'
import ConigJson from '../confrigation/config.json'
import jdata from '../PageLocators/home.json'
export class homepage{
    web : WebPage
    constructor(page : Page){
       this.web  = new WebPage(page)
    }
    async verifyTittle(){
        await this.web.vrifyTittle(jdata.htittle)
    }
    async myapp(){
    await this.web.launch(ConigJson.URL) 
    }
    async checkLogo(){
        await this.web.visible(jdata.himage)
    }
    async getText(){
        await this.web.gettext(jdata.htext)
    }
    async EnterText(){
    await this.web.enterData(jdata.XUN,ConigJson.UserName)
    await this.web.enterData(jdata.XUP,ConigJson.Password)
    }
    async Click(){
        await this.web.clickData(jdata.XLOGIN)
    }
    


}