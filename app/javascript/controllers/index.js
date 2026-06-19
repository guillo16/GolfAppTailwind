// Import and register all your controllers from the importmap via controllers/**/*_controller
import { application } from "controllers/application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
import DatepickerController from "./datepicker_controller"
import PaymentController from "./payment_controller"
import FlashController from "./flash_controller"
import NavbarController from "./navbar_controller"


eagerLoadControllersFrom("controllers", application)


application.register("datepicker", DatepickerController)
application.register("payment", PaymentController)
application.register("flash", FlashController)
application.register("navbar", NavbarController)
