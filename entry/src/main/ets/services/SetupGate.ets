import { common } from '@kit.AbilityKit';
import { preferences } from '@kit.ArkData';

/** One-time sensor setup marker. No privacy policy lives here. */
export class SetupGate {
  private static readonly STORE_NAME: string = 'phylab_setup';
  private static readonly KEY_DONE: string = 'sensor_setup_done_v2';
  private static done: boolean = false;

  static isDone(): boolean {
    return SetupGate.done;
  }

  static async load(context: common.UIAbilityContext): Promise<boolean> {
    try {
      let store = await preferences.getPreferences(context, SetupGate.STORE_NAME);
      let value: preferences.ValueType = await store.get(SetupGate.KEY_DONE, false);
      SetupGate.done = value === true;
    } catch (err) {
      SetupGate.done = false;
    }
    return SetupGate.done;
  }

  static async markDone(context: common.UIAbilityContext): Promise<void> {
    SetupGate.done = true;
    try {
      let store = await preferences.getPreferences(context, SetupGate.STORE_NAME);
      await store.put(SetupGate.KEY_DONE, true);
      await store.flush();
    } catch (err) {
    }
  }
}
