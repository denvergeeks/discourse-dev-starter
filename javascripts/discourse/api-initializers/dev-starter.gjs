import Component from "@glimmer/component";
import { action } from "@ember/object";
import { service } from "@ember/service";
import { apiInitializer } from "discourse/lib/api";
import DButton from "discourse/ui-kit/d-button";
import { i18n } from "discourse-i18n";

class DevStarterHeaderButton extends Component {
  @service toasts;

  @action
  sayHello() {
    this.toasts.success({
      duration: "short",
      data: { message: i18n(themePrefix("header_button.toast")) },
    });
  }

  <template>
    <li class="dev-starter-header-button">
      <DButton
        class="btn-flat icon dev-starter-header-button__btn"
        @action={{this.sayHello}}
        @icon="rocket"
        @translatedTitle={{i18n (themePrefix "header_button.title")}}
      />
    </li>
  </template>
}

export default apiInitializer((api) => {
  api.headerIcons.add("dev-starter", DevStarterHeaderButton, {
    before: "search",
  });
});
