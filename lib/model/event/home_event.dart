const int EVENT_HOME_PET_EDIT = 0;
const int EVENT_HOME_PET_EDIT_EGG_ROTATE = 1;
const int EVENT_HOME_PET_EDIT_EGG_BROKEN = 2;
const int EVENT_HOME_MAIN_LINE = 3;
const int EVENT_HOME_MAIN_LINE_STORY = 4;
const int EVENT_HOME_DETECTIVE = 6;
const int EVENT_HOME_FROM_GAME= 8;
const int EVENT_HOME_SHOW_UNLOCK_PET_LOCATION = 9;
const int EVENT_HOME_SHOW_UPGRADE_SCENE_TIP = 10;
class HomeEvent {
  int id;
  dynamic data;

  HomeEvent(this.id, {this.data});
}
